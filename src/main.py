import asyncio
from viam.module.module import Module
try:
    from models.alexi_test_model import AlexiTestModel
except ModuleNotFoundError:
    # when running as local module with run.sh
    from .models.alexi_test_model import AlexiTestModel


if __name__ == '__main__':
    asyncio.run(Module.run_from_registry())
