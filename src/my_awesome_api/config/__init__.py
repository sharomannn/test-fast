from my_awesome_api.config.app import AppSettings
from my_awesome_api.config.base import Settings
from my_awesome_api.config.broker import BrokerSettings
from my_awesome_api.config.cors import CORSSettings
from my_awesome_api.config.database import DatabaseSettings
from my_awesome_api.config.external_apis import ExternalAPISettings
from my_awesome_api.config.redis import RedisSettings
from my_awesome_api.config.settings import Settings as NewSettings

__all__ = [
    "AppSettings",
    "Settings",  # Backward compatibility
    "NewSettings",  # New modular settings
    "DatabaseSettings",
    "RedisSettings",
    "ExternalAPISettings",
    "BrokerSettings",
    "CORSSettings",
]
