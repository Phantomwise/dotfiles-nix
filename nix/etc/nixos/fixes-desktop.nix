{ config, pkgs, ... }:

{

	boot.kernelParams = [ "amdgpu.runpm=0" ];
	# Prevent GPU from sleeping. Hopefully fixes problem introduced by upgrading from kernel 7.3.0 to 7.3.5 and 7.3.6 causes the GPU to sleep when inactive and fail to wake.

}
