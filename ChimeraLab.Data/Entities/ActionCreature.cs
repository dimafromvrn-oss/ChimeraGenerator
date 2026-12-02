using System;
using ChimeraLab.Data.Entities;

namespace HimeraLab.Entities;

public class ActionCreature : BaseEntity
{
    public GameAction Action { get; set; }
    public Creature Creature { get; set; }
}