# PC-REBIRTH - Maintenance Technical Comparisons

## 1.Package Cache Management
Refurbised computers may have have limited sotrage capacity. Two APT commands were considered for managing cached package files.

1. `apt clean`
	- Function : Removes all downloaded package files from the cache
	- Advantage : Maximizes cache storage recovery
	- Disadvantage: Packages may need to be dowloaded again
	- Storage management : More thoroug cleanup
2. `apt autoclean`
	- - Function : Removes cached packages that can no longer be dowloaded
	- Advantage : Retains resusable packages files
	- Disadvantage: May recover less storage space
	- Storage management : Selective thorough cleanup
	
### Selected Solution: apt clean
The 'apt clean` command was selected because PC_REBIRTH focuses on refurbished computers that may have limited storage capacity. Unlike `apt autoclean`, which only removes cached packages that can no longer be downloaded, `apt clean` removes all downloaded package files from the cache, maximizing potential storage recovery. We want to prioritize saving storage space over keeping installation files for potential future reuse.

## 2.Software Upgrade Management
1. `apt upgrade`
	- Funtion : Upgrades packages without removing exisiting packages.
	- Advantages : Preserves installed software
	- Disadvantages : Some updates may be skipped
	- Security : Some security updates may be held back
2. `apt full-upgrade`
	- Funtion : Can remove existing packages to complete upgrades
	- Advantages : Handles more complex dependancy changes 
	- Disadvantages : Packages removal may affect system functionality
	- Security : Can install updates that require package removal

### Selected Solution : `apt upgrade`
The `apt upgrade` command was selected for the routine maintenance because its updates software without removing existing packages.
This reduces the risk of removing software needed by customers using refurbished computers
However, if some packages remain upgradables, the administrator can consider using `apt full-upgrade` after reviewing the proposed changes.

