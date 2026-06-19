package forestry.compat;

import forestry.api.client.IClientModuleHandler;
import forestry.api.modules.ForestryModule;
import forestry.api.modules.ForestryModuleIds;
import forestry.api.modules.IForestryModule;
import forestry.compat.curios.client.CuriosClientHandler;
import net.minecraft.resources.ResourceLocation;
import net.neoforged.fml.ModList;

import java.util.List;
import java.util.function.Consumer;

@ForestryModule
public class ModuleCurios implements IForestryModule {
	@Override
	public ResourceLocation getId() {
		return ForestryModuleIds.CURIOS;
	}

	@Override
	public List<String> getModDependencies() {
		return List.of("curios");
	}

	@Override
	public List<ResourceLocation> getModuleDependencies() {
		return List.of(ForestryModuleIds.CORE);
	}

	@Override
	public void registerClientHandler(Consumer<IClientModuleHandler> registrar) {
		if (ModList.get().isLoaded("curios")) {
			registrar.accept(new CuriosClientHandler());
		}
	}
}
