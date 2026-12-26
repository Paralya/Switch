""" The players who appear beside the newcomer: those with the most hours on the Switch V1, most hours first. """
# Imports
import base64
import json
from dataclasses import dataclass


# Classes
@dataclass(frozen=True)
class Regular:
	skin: str
	""" Name of their skin on textures.minecraft.net. """
	is_slim: bool = False

	@property
	def profile(self) -> str:
		""" NBT that dresses a mannequin, which the client downloads without asking Mojang who the player is. """
		skin: dict[str, object] = {"url": f"http://textures.minecraft.net/texture/{self.skin}"}
		if self.is_slim:
			skin["metadata"] = {"model": "slim"}
		value: str = base64.b64encode(json.dumps({"textures": {"SKIN": skin}}).encode()).decode()
		return f'profile:{{properties:[{{name:"textures",value:"{value}"}}]}}'


# Constants
STOUPY51: Regular = Regular("61d6a2c7248c23ead098a2ccca70cdf3d7f7e99a932ec0cb3f000f1d332b062a", is_slim=True)
LUXIO: Regular = Regular("515aa1cd68bca4e349cb42d28057fd9dde9e947914e160720adca9f290979d9e")
GOLDVISION98: Regular = Regular("47328cc49d90b2c0a3d564a639013e1c335f6d110913c90a316c844d8659c3dd")
OFCHARA: Regular = Regular("eb88b3924ca62c2130e08ed0944009971ffec081a9e3c9c2c4b626c64dddb0ae", is_slim=True)
ARTIGRRR: Regular = Regular("fe701fe7c6a4ab7f9502ef27d7cbe3427a1921d36d4a3effb12dc077f665ac06")
TREEKOZ: Regular = Regular("dea076ed695965da60209c2e5c890c0afa426084caa2180587a1181ebd53a661")
AIRDOX: Regular = Regular("41558d9133bb5d03e3a4918b938bebc69442a212776e34b71c76af75917625af", is_slim=True)
REDEMOLES: Regular = Regular("2f7f702eef7ba53db1c6660e45510afb5e227cb8da870926c03efcbbf1411613")
THITANAS: Regular = Regular("c3688e96100b258f6ae8020544ee1b324e8035a3d4ada49f88fdcc5215970d16")
ENLANIEL: Regular = Regular("b07191c2aa8cab2a04eace91735c951cef485f79029bec89cfa9843811b6aadd")
XIAOJUUUN: Regular = Regular("e8e8f3522e6394af820b965974848518059be7f20d429e104c4898cf82338d7", is_slim=True)
BOMBY: Regular = Regular("485a29718fe7b3c068455cffe4fd01b1dc65d67c8419e0fb029639a21cc8bd3f")
RAGIEL: Regular = Regular("b5137e620308481ce877b3066b698cacabb34d73a268667f5b7149cd9da29a")
KCHOUKY: Regular = Regular("ea1d173efca671137034a03971d997ebe464d8647ac7133886ede85cb0026e6", is_slim=True)
JULDRAGONNE: Regular = Regular("f20dd504259e159b4e37f887d2c09488d7176359e1110eba6d965fc692f12866", is_slim=True)
MIZANATHOS: Regular = Regular("cdd851e23917917519d19cdd8e4d41a548e77f495eb4a97319e6e08e4c03ad4f")

