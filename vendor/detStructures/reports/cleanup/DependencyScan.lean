module
import all DetStructures
import all DetStructures.ArrayPath
import all DetStructures.ArrayPath.Consequences
import all DetStructures.ArrayPath.Consistency
import all DetStructures.ArrayPath.Construction
import all DetStructures.ArrayPath.Decode
import all DetStructures.ArrayPath.Depth
import all DetStructures.ArrayPath.Finite
import all DetStructures.ArrayPath.Finite.Decode
import all DetStructures.ArrayPath.Main
import all DetStructures.ArrayPath.RationalDecode
import all DetStructures.ArrayPath.Space
import all DetStructures.ArrayPath.Uniqueness
import all DetStructures.Basic
import all DetStructures.Biorthogonal
import all DetStructures.Biorthogonal.Contour
import all DetStructures.Biorthogonal.Power
import all DetStructures.Biorthogonal.Residue
import all DetStructures.BiorthogonalSpan
import all DetStructures.BirthContour
import all DetStructures.BirthDuality
import all DetStructures.Contour.Kernel
import all DetStructures.Contour.Poles
import all DetStructures.Contour.Series
import all DetStructures.Convolutions
import all DetStructures.Convolutions.Bounds
import all DetStructures.Convolutions.Core
import all DetStructures.Convolutions.Deformation
import all DetStructures.Convolutions.Endpoints
import all DetStructures.Convolutions.IteratedPropagation
import all DetStructures.Convolutions.Propagation
import all DetStructures.Convolutions.Spatial
import all DetStructures.Convolutions.Tail
import all DetStructures.Convolutions.Virtual
import all DetStructures.Correlations
import all DetStructures.Correlations.Cutoff
import all DetStructures.Correlations.FromCutoff
import all DetStructures.Correlations.Limit
import all DetStructures.Correlations.Restriction
import all DetStructures.Correlations.Series
import all DetStructures.CountableEnsemble
import all DetStructures.CountableEnsemble.Bounds
import all DetStructures.CountableEnsemble.Gram
import all DetStructures.CountableEnsemble.KernelLimit
import all DetStructures.CountableEnsemble.KernelLimit.Convergence
import all DetStructures.CountableEnsemble.KernelLimit.Expansion
import all DetStructures.CountableEnsemble.KernelLimit.Gauge
import all DetStructures.CountableEnsemble.KernelLimit.ModelEntries
import all DetStructures.CountableEnsemble.KernelLimit.Resolvent
import all DetStructures.CountableEnsemble.KernelLimit.SpatialMatrix
import all DetStructures.CountableEnsemble.Propagation
import all DetStructures.CountableEnsemble.VirtualGram
import all DetStructures.DeterminantalDensity
import all DetStructures.DeterminantalDensity.FiniteModel
import all DetStructures.DeterminantalDensity.FiniteModel.Chains
import all DetStructures.DeterminantalDensity.FiniteModel.Core
import all DetStructures.DeterminantalDensity.FiniteModel.Correlations
import all DetStructures.DeterminantalDensity.FiniteModel.Events
import all DetStructures.DeterminantalDensity.Links
import all DetStructures.DeterminantalDensity.Top
import all DetStructures.DoobTransform
import all DetStructures.EynardMehta
import all DetStructures.EynardMehta.BlockHistory
import all DetStructures.EynardMehta.BlockTransfer
import all DetStructures.EynardMehta.Bordered
import all DetStructures.EynardMehta.Coefficients
import all DetStructures.EynardMehta.Correlations
import all DetStructures.EynardMehta.ExtendedKernel
import all DetStructures.EynardMehta.FiniteBiorthogonal
import all DetStructures.EynardMehta.FinitePointProcess
import all DetStructures.EynardMehta.GenericCauchyBinet
import all DetStructures.EynardMehta.PrincipalMinors
import all DetStructures.EynardMehta.TestPoints
import all DetStructures.EynardMehta.VirtualChain
import all DetStructures.EynardMehta.VirtualCorrelations
import all DetStructures.EynardMehta.VirtualFredholm
import all DetStructures.EynardMehta.VirtualGenerating
import all DetStructures.Foundations
import all DetStructures.Gibbs
import all DetStructures.Gibbs.Density
import all DetStructures.Gibbs.Inverse
import all DetStructures.Gibbs.Stack
import all DetStructures.Gibbs.Support
import all DetStructures.Gibbs.Tower
import all DetStructures.Graph
import all DetStructures.Harmonic
import all DetStructures.HarmonicSemigroup
import all DetStructures.HarmonicSemigroup.Discrete
import all DetStructures.HarmonicSemigroup.Generator
import all DetStructures.IntegerGraph
import all DetStructures.Intertwining
import all DetStructures.Intertwining.CDF
import all DetStructures.Intertwining.CauchyBinet
import all DetStructures.Intertwining.Indicators
import all DetStructures.Intertwining.IntegerPlancherel
import all DetStructures.KarlinMcGregor
import all DetStructures.KarlinMcGregor.CauchyBinet
import all DetStructures.KarlinMcGregor.Delta
import all DetStructures.KarlinMcGregor.FiniteSemigroup
import all DetStructures.KarlinMcGregor.Generator
import all DetStructures.KarlinMcGregor.MinorSemigroup
import all DetStructures.KarlinMcGregor.Scan
import all DetStructures.KarlinMcGregor.Semigroup
import all DetStructures.KarlinMcGregor.Truncation
import all DetStructures.KernelAssembly
import all DetStructures.KernelAssembly.Algebra
import all DetStructures.KernelAssembly.Contours
import all DetStructures.KernelAssembly.FiniteSum
import all DetStructures.Main
import all DetStructures.Main.CanonicalLaw
import all DetStructures.Main.Zero
import all DetStructures.MarkovFunctions
import all DetStructures.MarkovFunctions.Evolution
import all DetStructures.MarkovFunctions.Lumping
import all DetStructures.MarkovFunctions.Path
import all DetStructures.MarkovFunctions.Projection
import all DetStructures.Multilevel.ArrayGenerator
import all DetStructures.Multilevel.ArrayGenerator.Base
import all DetStructures.Multilevel.ArrayGenerator.Clocks
import all DetStructures.Multilevel.ArrayGenerator.Fibre
import all DetStructures.Multilevel.ArrayGenerator.Induction
import all DetStructures.Multilevel.ArrayGenerator.Lift
import all DetStructures.Multilevel.ArrayTruncation
import all DetStructures.Multilevel.Evolution
import all DetStructures.Multilevel.Evolution.Prefix
import all DetStructures.Multilevel.Evolution.Support
import all DetStructures.Multilevel.Fibre
import all DetStructures.Multilevel.FiniteArray
import all DetStructures.Multilevel.FiniteArray.Geometry
import all DetStructures.Multilevel.FiniteIntertwining
import all DetStructures.Multilevel.GeneratorLift
import all DetStructures.Multilevel.InitialPrefix
import all DetStructures.Multilevel.InitialPrefix.Raw
import all DetStructures.Multilevel.InitialPrefix.Tower
import all DetStructures.Multilevel.Proposition222
import all DetStructures.Multilevel.SemigroupIntertwining
import all DetStructures.Multilevel.StackDynamics
import all DetStructures.Multilevel.StackDynamics.Generator
import all DetStructures.Multilevel.StackDynamics.Raw
import all DetStructures.Multilevel.StackDynamics.UpperClock
import all DetStructures.Multilevel.TwoLevelGenerator
import all DetStructures.Packed
import all DetStructures.PackedDeterminantalLaw
import all DetStructures.PackedLaw
import all DetStructures.PackedLaw.Decode
import all DetStructures.PackedLaw.Finite
import all DetStructures.PackedLaw.Trajectory
import all DetStructures.PackedLaw.Uniqueness
import all DetStructures.PackedSupport
import all DetStructures.Path
import all DetStructures.Path.BirthGeometry
import all DetStructures.Path.Continuous
import all DetStructures.Path.Continuous.FDD
import all DetStructures.Path.Continuous.FDD.Algebra
import all DetStructures.Path.Discrete
import all DetStructures.Path.Discrete.FDD
import all DetStructures.Path.Hitting
import all DetStructures.Path.IndependentTransitions
import all DetStructures.Path.Interpolation
import all DetStructures.Path.NonCollision
import all DetStructures.Path.PoissonClock
import all DetStructures.Path.PoissonClock.Definitions
import all DetStructures.Path.PoissonClock.Erlang
import all DetStructures.Path.PoissonClock.Erlang.Integral
import all DetStructures.Path.PoissonClock.Erlang.Memoryless
import all DetStructures.Path.PoissonClock.FDD
import all DetStructures.Path.PoissonClock.FDD.Ordered
import all DetStructures.Path.PoissonClock.Marginal
import all DetStructures.Path.PoissonClock.Probability
import all DetStructures.Path.ProcessIndependence
import all DetStructures.Path.ProductSemigroup
import all DetStructures.Path.Survival
import all DetStructures.Patterns
import all DetStructures.Plancherel
import all DetStructures.Projection
import all DetStructures.SpectralAlgebra
import all DetStructures.SpectralMoments
import all DetStructures.SpectralMoments.Compact
import all DetStructures.SpectralMoments.Discrete
import all DetStructures.Statements
import all DetStructures.TwoLevel.Backward
import all DetStructures.TwoLevel.BirthDerivative
import all DetStructures.TwoLevel.ClockIdentification
import all DetStructures.TwoLevel.CumulativeDerivative
import all DetStructures.TwoLevel.Doob
import all DetStructures.TwoLevel.Dynamics
import all DetStructures.TwoLevel.Dynamics.Boundary
import all DetStructures.TwoLevel.Dynamics.Completion
import all DetStructures.TwoLevel.Dynamics.Geometry
import all DetStructures.TwoLevel.Dynamics.Model
import all DetStructures.TwoLevel.FiniteDoob
import all DetStructures.TwoLevel.FiniteODE
import all DetStructures.TwoLevel.FiniteTruncation
import all DetStructures.TwoLevel.Initial
import all DetStructures.TwoLevel.InitialDeterminant
import all DetStructures.TwoLevel.InitialDeterminant.Entries
import all DetStructures.TwoLevel.InitialDeterminant.Geometry
import all DetStructures.TwoLevel.InitialDeterminant.Peeling
import all DetStructures.TwoLevel.LowerMarginal
import all DetStructures.TwoLevel.LowerMarginal.Boundaries
import all DetStructures.TwoLevel.LowerMarginal.Columns
import all DetStructures.TwoLevel.LowerMarginal.Cutoff
import all DetStructures.TwoLevel.Marginals
import all DetStructures.TwoLevel.Marginals.BlockAlgebra
import all DetStructures.TwoLevel.Marginals.FiniteSum
import all DetStructures.TwoLevel.Marginals.UpperAlgebra
import all DetStructures.TwoLevel.Marginals.UpperColumns
import all DetStructures.TwoLevel.Marginals.UpperSummability
import all DetStructures.TwoLevel.Support
import all DetStructures.TwoLevel.Theorem220
import all DetStructures.TwoLevel.UpperMarginal
import all DetStructures.TwoLevel.UpperProcess
import all DetStructures.TwoLevel.Zero
import all DetStructures.Uniformization
import all DetStructures.Uniformization.Admissibility
import all DetStructures.Uniformization.BirthTruncation
import all DetStructures.Uniformization.BoundsIndependence
import all DetStructures.Uniformization.FiniteDynamics
import all DetStructures.Uniformization.FiniteTruncation
import all DetStructures.Uniformization.Generator
import all DetStructures.Uniformization.Lumping
import all DetStructures.Uniformization.ProjectionConsistency
import all DetStructures.Uniformization.Semigroup
import all DetStructures.VirtualBasisGauge
import all DetStructures.VirtualBasisGauge.Coefficients
import all DetStructures.VirtualBasisGauge.Conversion
import all DetStructures.VirtualBasisGauge.Independence
import all DetStructures.VirtualBasisGauge.Matrix
import all DetStructures.VirtualBasisGauge.Pairing

import Lean.Util.FoldConsts
open Lean Elab Command
run_meta do
  let env ← getEnv
  let mut rows : Array Json := #[]
  for idx in [:env.header.moduleNames.size] do
    let modName := env.header.moduleNames[idx]!
    if modName.toString == "DetStructures" || modName.toString.startsWith "DetStructures." then
      let mdata := env.header.moduleData[idx]!
      for i in [:mdata.constNames.size] do
        let name := mdata.constNames[i]!
        let ci := ((env.setExporting false).find? name).getD mdata.constants[i]!
        let kind := match ci with
          | .thmInfo _ => "theorem"
          | .defnInfo _ => "definition"
          | .axiomInfo _ => "axiom"
          | .opaqueInfo _ => "opaque"
          | .inductInfo _ => "inductive"
          | .ctorInfo _ => "constructor"
          | .recInfo _ => "recursor"
          | .quotInfo _ => "quotient"
        rows := rows.push <| Json.mkObj [
          ("name", toJson name.toString), ("module", toJson modName.toString),
          ("kind", toJson kind), ("typeHash", toJson (toString ci.type.hash)),
          ("hasValue", toJson (ci.value? (allowOpaque := true)).isSome),
          ("dependencies", toJson (ci.getUsedConstantsAsSet.toArray.map Name.toString))]
  liftM <| IO.FS.writeFile "reports/cleanup/compiled-dependencies.json" (Json.pretty (toJson rows))
  logInfo m!"Exported {rows.size} project constants"
