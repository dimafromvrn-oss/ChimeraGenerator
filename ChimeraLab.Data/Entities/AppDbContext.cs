using HimeraLab.Entities;
using Microsoft.EntityFrameworkCore;

namespace ChimeraLab.Data.Entities;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Creature> Creatures { get; set; }
    public DbSet<CreatureType> CreatureTypes { get; set; }
    public DbSet<Language> Languages { get; set; }
    public DbSet<LanguageCreature> LanguageCreatures { get; set; }
    public DbSet<SavingThrow> SavingThrows { get; set; }
    public DbSet<SavingThrowCreature> SavingThrowCreatures { get; set; }
    public DbSet<Skill> Skills { get; set; }
    public DbSet<SkillCreature> SkillCreatures { get; set; }
    public DbSet<SpeedType> SpeedTypes { get; set; }
    public DbSet<SpeedCreature> SpeedCreatures { get; set; }
    public DbSet<GameAction> GameActions { get; set; }
    public DbSet<ActionCreature> ActionCreatures { get; set; }
    public DbSet<Feat> Feats { get; set; }
    public DbSet<CreatureFeat> CreatureFeats { get; set; }
    public DbSet<Attack> Attacks { get; set; }
    public DbSet<DamageType> DamageTypes { get; set; }

    public DbSet<User> Users { get; set; }
    public DbSet<Role> Roles { get; set; }
    public DbSet<Saved> SavedItems { get; set; }

    public DbSet<GenerationTable> GenerationTables { get; set; }
    public DbSet<GenerationTableCreature> GenerationTableCreatures { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        
        modelBuilder.Entity<Creature>().ToTable("Creatures");
        modelBuilder.Entity<CreatureType>().ToTable("Creature_types");
        modelBuilder.Entity<Language>().ToTable("Languages");
        modelBuilder.Entity<LanguageCreature>().ToTable("Languages_Creatures");
        modelBuilder.Entity<Attack>().ToTable("Attacks");
        modelBuilder.Entity<User>().ToTable("Users");
        modelBuilder.Entity<Role>().ToTable("Roles");
        modelBuilder.Entity<Saved>().ToTable("Saved");
        modelBuilder.Entity<GameAction>().ToTable("Actions");
        modelBuilder.Entity<ActionCreature>().ToTable("Actions_Creatures");

        modelBuilder.Entity<Skill>().ToTable("Skills");
        modelBuilder.Entity<SkillCreature>().ToTable("Skills_Creatures");
        modelBuilder.Entity<SavingThrow>().ToTable("Saving_throws");
        modelBuilder.Entity<SavingThrowCreature>().ToTable("Saving_throws_creatures");
        modelBuilder.Entity<SpeedType>().ToTable("Speed");
        modelBuilder.Entity<SpeedCreature>().ToTable("Speed_Creatures");
        modelBuilder.Entity<Feat>().ToTable("Feats");
        modelBuilder.Entity<CreatureFeat>().ToTable("Creatures_Feats");
        modelBuilder.Entity<DamageType>().ToTable("Damage_types");
        modelBuilder.Entity<GenerationTable>().ToTable("Generation_tables");
        modelBuilder.Entity<GenerationTableCreature>().ToTable("Generation_tables_Creatures");
            
        modelBuilder.Entity<Creature>()
            .HasOne(c => c.Type)
            .WithMany()
            .HasForeignKey("TypeId");
            
        modelBuilder.Entity<Saved>()
            .HasOne(s => s.User)
            .WithMany(u => u.SavedItems)
            .HasForeignKey("UserId")
            .OnDelete(DeleteBehavior.Cascade);
            
        modelBuilder.Entity<Saved>().HasOne(s => s.Hybrid).WithMany().HasForeignKey("HybridId").OnDelete(DeleteBehavior.Restrict);
        modelBuilder.Entity<Saved>().HasOne(s => s.Base).WithMany().HasForeignKey("BaseId").OnDelete(DeleteBehavior.Restrict);
        modelBuilder.Entity<Saved>().HasOne(s => s.Donor).WithMany().HasForeignKey("DonorId").OnDelete(DeleteBehavior.Restrict);
            
        modelBuilder.Entity<Creature>().HasMany(c => c.Attacks).WithOne(a => a.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.LanguageCreatures).WithOne(lc => lc.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.SkillCreatures).WithOne(sc => sc.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.SavingThrowCreatures).WithOne(sc => sc.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.SpeedCreatures).WithOne(sc => sc.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.ActionCreatures).WithOne(ac => ac.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.CreatureFeats).WithOne(cf => cf.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<Creature>().HasMany(c => c.GenerationTableCreatures).WithOne(gtc => gtc.Creature).HasForeignKey("CreatureId").OnDelete(DeleteBehavior.Cascade);
            
        modelBuilder.Entity<GenerationTable>()
            .HasMany(gt => gt.Entries)
            .WithOne(gtc => gtc.Table)
            .HasForeignKey("TableId")
            .OnDelete(DeleteBehavior.Cascade);
            
        modelBuilder.Entity<Role>().HasData(
            new Role { Id = Guid.Parse("11111111-1111-1111-1111-111111111111"), Name = "user" },
            new Role { Id = Guid.Parse("22222222-2222-2222-2222-222222222222"), Name = "admin" }
        );
    }
}
    
    

    
            