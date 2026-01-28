from dataclasses import dataclass, field
import json
from typing import final

import structlog
from faststream.kafka import KafkaBroker

from my_awesome_api.application.dtos.artifact import ArtifactAdmissionNotificationDTO
from my_awesome_api.application.interfaces.message_broker import MessageBrokerPublisherProtocol
from my_awesome_api.infrastructures.mappers.artifact import InfrastructureArtifactMapper


@final
@dataclass(frozen=True, slots=True, kw_only=True)
class KafkaPublisher(MessageBrokerPublisherProtocol):
    """
    Kafka implementation of the MessageBrokerPublisherProtocol.
    Publishes artifact admission notifications to a Kafka topic.
    """

    broker: KafkaBroker
    topic: str = field(default="new_artifacts")
    mapper: InfrastructureArtifactMapper

    async def publish_new_artifact(
        self, artifact: ArtifactAdmissionNotificationDTO
    ) -> None:
        """
        Publishes a new artifact admission notification to Kafka.

        Args:
            artifact: The ArtifactAdmissionNotificationDTO to publish.

        Raises:
            Exception: If publishing the message fails.
        """
        try:
            artifact_dict = self.mapper.to_admission_notification_dict(artifact)
            await self.broker.publish(
                key=artifact_dict["inventory_id"],
                message=json.dumps(artifact_dict, ensure_ascii=False),
                topic=self.topic,
            )
        except Exception as e:
            logger = structlog.get_logger(__name__)
            logger.error("Failed to publish artifact", error=str(e))
            raise
