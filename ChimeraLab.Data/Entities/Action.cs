using ChimeraLab.Data.Entities;

namespace HimeraLab.Entities;

public class GameAction : BaseEntity
{
    public string Name { get; set; } = null!;
    public string Description { get; set; } = null!;
}