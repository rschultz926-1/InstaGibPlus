class NewDM extends BotPack.DeathMatchPlus;

var IGPlus_WeaponImplementation WImp;

function PostBeginPlay()
{
	ForEach AllActors(Class'IGPlus_WeaponImplementation', WImp)
        break;

    Super.PostBeginPlay();
}

// Passes the weapon the killer used, rather than the one he has out at the time.
// Allows differentiation of kill messages if kill was a headshot.
function BroadcastRegularDeathMessage(Pawn Killer, Pawn Other, name DamageType)
{
	local int SwitchNum;
	local bbPlayer bbVictimP;
	local class<Weapon> KillerWeapon;

    if (DamageType == 'Eradicated')
        BroadcastLocalizedMessage(class'EradicatedDeathMessage', 0, Killer.PlayerReplicationInfo, Other.PlayerReplicationInfo, None);
    else if (DamageType == 'Gibbed')
        BroadcastLocalizedMessage(DeathMessageClass, 8, Killer.PlayerReplicationInfo, Other.PlayerReplicationInfo, None);
    else {
        bbVictimP = bbPlayer(Other);
        if (bbVictimP != None && bbVictimP.DamagedByWeapon != None)
            KillerWeapon = bbVictimP.DamagedByWeapon;
        else if (Killer.Weapon != None)
            KillerWeapon = Killer.Weapon.Class;

        if (KillerWeapon != None) {
            SwitchNum = 0;
            if (DamageType == 'Decapitated')
                SwitchNum = 9;
            BroadcastLocalizedMessage(DeathMessageClass, SwitchNum, Killer.PlayerReplicationInfo, Other.PlayerReplicationInfo, KillerWeapon);
        } else
            BroadcastLocalizedMessage(DeathMessageClass, 0, Killer.PlayerReplicationInfo, Other.PlayerReplicationInfo, None);
    }
}