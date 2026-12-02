namespace ChimeraLab.Data.Entities;

public class SkillCreature : BaseEntity
{
    public Skill Skill { get; set; }
    public Creature Creature { get; set; }
    public bool DoubleProficiency { get; set; }
}