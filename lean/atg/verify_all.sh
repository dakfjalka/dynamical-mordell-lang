#!/usr/bin/env bash
# Isolate the older toolchain used for the paper's geometric input.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=${1:-"$here/.lake/replay"}
mkdir -p "$work"
cd "$work"
work=$PWD
pin=d8a83e95f2784780115951f4e26343f0de305676
if [[ ! -d oai/.git ]]; then
    git init -q oai
    git -C oai remote add origin https://github.com/openai/math.git
    git -C oai sparse-checkout init --cone
    git -C oai sparse-checkout set lean/OAI
    git -C oai fetch --depth=1 --filter=blob:none origin "$pin"
    git -C oai checkout -q --detach FETCH_HEAD
fi
test "$(git -C oai rev-parse HEAD)" = "$pin"
git -C oai diff --exit-code HEAD -- lean/OAI
echo "OAI $pin"
mkdir -p proof
cd proof
for file in lean-toolchain lakefile.toml lake-manifest.json; do
    if [[ -e "$file" ]]; then cmp "$here/$file" "$file"; else cp "$here/$file" .; fi
done
if [[ ! -e OAI ]]; then ln -s ../oai/lean/OAI OAI; fi
test "$(cd OAI && pwd -P)" = "$(cd ../oai/lean/OAI && pwd -P)"
lean --version
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-12}
if [[ ! -d .lake/packages/mathlib/.lake/build/lib/lean ]]; then lake exe cache get; fi
lake build OAI.NumberTheory.Transcendence.Geo.Proj.AmpleProper \
    OAI.NumberTheory.Transcendence.Modularity.EC.Charts \
    OAI.NumberTheory.Transcendence.Modularity.EC.Cursor \
    OAI.AlgebraicGeometry.AbelianModuli.HilbertConstruction.Smooth.ProductRigidity \
    OAI.NumberTheory.Transcendence.Geo.Point.Section \
    OAI.NumberTheory.Transcendence.Geo.Proj.AmplePowers \
    OAI.NumberTheory.Transcendence.Geo.Point.ExtGeom \
    OAI.NumberTheory.Transcendence.MixedTate.AV.Division \
    Mathlib.AlgebraicGeometry.Morphisms.FlatDescent Mathlib.AlgebraicGeometry.Morphisms.LocalFlatDescent \
    Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant Mathlib.AlgebraicGeometry.Sites.Fpqc \
    Mathlib.RingTheory.Etale.Field \
    Mathlib.Order.Filter.AtTopBot.Prod \
    Mathlib.Data.Set.Finite.Basic Mathlib.Logic.Function.Basic \
    Mathlib.Algebra.Polynomial.Monic Mathlib.RingTheory.IntegralClosure.IntegrallyClosed \
    Mathlib.RingTheory.Adjoin.Basic \
    Mathlib.RingTheory.Flat.TorsionFree \
    Mathlib.AlgebraicGeometry.Morphisms.IsIso \
    Mathlib.Algebra.Polynomial.Reverse Mathlib.Algebra.Polynomial.Roots \
    Mathlib.LinearAlgebra.QuadraticForm.AlgClosed Mathlib.RingTheory.Polynomial.Resultant.Basic \
    Mathlib.LinearAlgebra.Matrix.Adjugate Mathlib.LinearAlgebra.Matrix.Determinant.Basic \
    Mathlib.LinearAlgebra.Eigenspace.Triangularizable Mathlib.LinearAlgebra.Quotient.Basic \
    Mathlib.RingTheory.Length Mathlib.RingTheory.LocalRing.Length \
    Mathlib.Data.Set.Card Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs \
    Mathlib.Algebra.CharZero.Infinite Mathlib.Algebra.MvPolynomial.Division \
    Mathlib.Algebra.MvPolynomial.Funext Mathlib.Algebra.Polynomial.Derivative \
    Mathlib.Algebra.Polynomial.Homogenize Mathlib.AlgebraicGeometry.FunctionField \
    Mathlib.FieldTheory.IntermediateField.Adjoin.Algebra Mathlib.FieldTheory.Minpoly.Field \
    Mathlib.Order.Fin.SuccAboveOrderIso Mathlib.RingTheory.MvPolynomial.EulerIdentity \
    Mathlib.RingTheory.MvPolynomial.Homogeneous \
    Mathlib.Analysis.Real.Sqrt Mathlib.RingTheory.AlgebraicIndependent.AlgebraicClosure \
    Mathlib.Algebra.MvPolynomial.Nilpotent Mathlib.Algebra.MvPolynomial.PDeriv \
    Mathlib.Algebra.Polynomial.Degree.Lemmas Mathlib.Algebra.Polynomial.FieldDivision \
    Mathlib.Algebra.Polynomial.Monomial Mathlib.FieldTheory.AlgebraicClosure \
    Mathlib.FieldTheory.Perfect Mathlib.FieldTheory.RatFunc.Luroth \
    Mathlib.LinearAlgebra.Basis.VectorSpace Mathlib.LinearAlgebra.Dimension.Finrank \
    Mathlib.LinearAlgebra.Dimension.RankNullity Mathlib.LinearAlgebra.FiniteDimensional.Basic \
    Mathlib.RingTheory.Algebraic.Basic Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis \
    Mathlib.RingTheory.Derivation.Basic Mathlib.RingTheory.Derivation.MapCoeffs \
    Mathlib.RingTheory.Etale.Kaehler Mathlib.RingTheory.Ideal.Operations \
    Mathlib.RingTheory.Localization.Module Mathlib.RingTheory.Polynomial.Basic \
    Mathlib.RingTheory.UniqueFactorizationDomain.Multiplicity \
    Mathlib.Algebra.Algebra.Basic Mathlib.Algebra.BigOperators.Fin \
    Mathlib.Algebra.MvPolynomial.Basic Mathlib.Algebra.MvPolynomial.CommRing \
    Mathlib.Algebra.MvPolynomial.Degrees Mathlib.Algebra.MvPolynomial.Eval \
    Mathlib.Algebra.MvPolynomial.Monad Mathlib.Algebra.MvPolynomial.NoZeroDivisors \
    Mathlib.Algebra.Order.AddGroupWithTop Mathlib.Algebra.Order.BigOperators.Group.Finset \
    Mathlib.Algebra.Order.Floor.Ring Mathlib.Algebra.Polynomial.AlgebraMap \
    Mathlib.Algebra.Polynomial.Degree.TrailingDegree Mathlib.Algebra.Polynomial.Div \
    Mathlib.Algebra.Polynomial.Splits Mathlib.Analysis.SpecificLimits.Basic \
    Mathlib.Basic.Real.Basic Mathlib.Data.Nat.GCD.Basic \
    Mathlib.Data.Rat.Floor Mathlib.FieldTheory.IntermediateField.Adjoin.Basic \
    Mathlib.FieldTheory.IsAlgClosed.Basic Mathlib.LinearAlgebra.Dimension.Constructions \
    Mathlib.LinearAlgebra.Matrix.DotProduct Mathlib.LinearAlgebra.Matrix.Symmetric \
    Mathlib.LinearAlgebra.Projection Mathlib.NumberTheory.Real.Irrational \
    Mathlib.RingTheory.Ideal.KrullsHeightTheorem Mathlib.RingTheory.Localization.AtPrime.Basic \
    Mathlib.RingTheory.Localization.FractionRing Mathlib.RingTheory.Polynomial.UniqueFactorization \
    Mathlib.RingTheory.Valuation.Basic Mathlib.Tactic.FieldSimp \
    Mathlib.Tactic.FinCases Mathlib.Tactic.Linarith \
    Mathlib.Tactic.LinearCombination Mathlib.Tactic.NormNum \
    Mathlib.Tactic.Positivity Mathlib.Tactic.Ring \
    Mathlib.Topology.Algebra.Group.SubmonoidClosure Mathlib.Topology.Algebra.Ring.Real \
    Mathlib.Topology.Instances.AddCircle.DenseSubgroup Mathlib.Topology.Instances.AddCircle.Real \
    Mathlib.Topology.Instances.Rat Mathlib.Topology.Order.Lattice \
    Mathlib.RingTheory.DiscreteValuationRing.Basic Mathlib.RingTheory.UniqueFactorizationDomain.Basic \
    Mathlib.Algebra.Module.Submodule.Union Mathlib.Analysis.Subadditive Mathlib.Analysis.SpecialFunctions.Log.Basic \
    Mathlib.Analysis.SpecialFunctions.Pow.Real Mathlib.LinearAlgebra.FiniteDimensional.Lemmas \
    Mathlib.RingTheory.Ideal.Cotangent Mathlib.AlgebraicGeometry.PullbackCarrier Mathlib.AlgebraicGeometry.AlgClosed.Basic \
    Mathlib.RingTheory.Unramified.LocalRing Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra Mathlib.RingTheory.OrderOfVanishing.Basic \
    Mathlib.FieldTheory.FinTrdeg Mathlib.FieldTheory.RatFunc.AsPolynomial \
    OAI.NumberTheory.Vojta.Geometry.HeightAndFiniteness \
    OAI.NumberTheory.Transcendence.Geo.An.SmoothLift \
    OAI.NumberTheory.Vojta.Geometry.Birational.ResolutionCriteria \
    OAI.NumberTheory.Transcendence.Fields.Kaehler \
    OAI.NumberTheory.Vojta.Geometry.Logarithmic.LocalFormula \
    OAI.NumberTheory.Vojta.Geometry.Birational.PoleCriterion \
    OAI.NumberTheory.Vojta.Geometry.Logarithmic.SmoothDifferentials \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Shrink \
    OAI.NumberTheory.Transcendence.Geo.Smooth.PD \
    OAI.NumberTheory.Transcendence.Geo.Ideal.Multiplicity \
    OAI.NumberTheory.Vojta.Geometry.Logarithmic.Boundary \
    OAI.NumberTheory.Vojta.Geometry.Numerical.RationalEffectivity \
    OAI.NumberTheory.Vojta.Geometry.Birational.Existence \
    OAI.NumberTheory.Transcendence.PeriodRelations.BettiCycles.GenericRank \
    OAI.NumberTheory.Vojta.Geometry.Logarithmic.Discrepancy \
    OAI.NumberTheory.Vojta.Geometry.Exceptional.ResolutionIndependence \
    OAI.NumberTheory.Vojta.Geometry.Scheme.GeometricIntegrality \
    OAI.NumberTheory.Transcendence.Geo.Scheme.RankComp \
    OAI.NumberTheory.Transcendence.Geo.PD.Equations \
    OAI.NumberTheory.Transcendence.Geo.Point.LocalYoneda \
    OAI.NumberTheory.Transcendence.Geo.Ideal.Decompose \
    OAI.NumberTheory.Vojta.Geometry.Birational.ResolutionTransport \
    OAI.NumberTheory.Vojta.Geometry.Height.HeightAndCounting \
    OAI.NumberTheory.Vojta.Geometry.Height.LinearSystems \
    OAI.NumberTheory.Transcendence.Arith.AlgHeight.Operations \
    OAI.NumberTheory.Transcendence.Arith.AlgHeight.Roots \
    OAI.NumberTheory.Vojta.Geometry.LineBundle.SectionOperations \
    OAI.NumberTheory.Vojta.Geometry.Scheme.FunctionFieldExtension \
    OAI.NumberTheory.Vojta.ValuativeCriterion \
    OAI.NumberTheory.Transcendence.Geo.Point.AChart \
    OAI.NumberTheory.Transcendence.Geo.Proj.LineExtension \
    OAI.NumberTheory.Vojta.Geometry.Scheme.IntegralSaturation \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Regular \
    OAI.NumberTheory.Transcendence.Geo.Proj.Dimension \
    OAI.NumberTheory.Transcendence.Geo.Proj.RelHyperplane \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Reduced \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Basic \
    OAI.NumberTheory.Transcendence.Deep.ProjectiveLine.Line \
    OAI.NumberTheory.Transcendence.Geo.Proj.RelMat \
    OAI.NumberTheory.Transcendence.Geo.Point.Local \
    OAI.NumberTheory.Vojta.Geometry.Numerical.CurveDegree \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Criterion \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Dimension \
    OAI.NumberTheory.Vojta.Geometry.Birational.Hartogs \
    OAI.NumberTheory.Vojta.Geometry.Birational.IsomorphismLocus \
    OAI.NumberTheory.Transcendence.Geo.Cycle.Family \
    OAI.NumberTheory.Transcendence.Geo.Log.Pole \
    OAI.NumberTheory.Transcendence.Geo.Smooth.DimensionSmooth \
    OAI.NumberTheory.Transcendence.Geo.Smooth.Difference \
    OAI.NumberTheory.Transcendence.Geo.Proj.Polynomial \
    OAI.NumberTheory.Transcendence.Shared.MvPolynomial.Support \
    OAI.NumberTheory.Vojta.Geometry.Scheme.Image \
    OAI.NumberTheory.Transcendence.Geo.Point.Params \
    OAI.NumberTheory.Vojta.Geometry.Numerical.FiniteDimension \
    OAI.NumberTheory.Vojta.Geometry.LineBundle.Volume \
    OAI.NumberTheory.Transcendence.Geo.Smooth.SNCBasic \
    OAI.NumberTheory.Transcendence.Arith.Local.Adic \
    OAI.NumberTheory.PadicHodge.PeriodInvariants.FiniteEtaleWittLift
deps=$(lake env printenv LEAN_PATH)
test -n "$deps"
out=$(mktemp -d "$work/replay.XXXXXX")
echo "DML build $out"
cp lean-toolchain "$out/"
cd "$out"
mkdir DML
cp "$here/../DML/"{Returns,Dense,Components,Surface,Backward,Schemes,Restriction,Height,Peaks,SelectedChain,HeightLimit,Expanding,Sparse,Divided,Interpolation,Padic,LocalReturn,ResidueCycle,Precision,AffineCycle,History,LocalBackward}.lean DML/
# Mathlib 4.34.1 calls this valuation and the factorial bound padicValNat.
sed 's/multiplicity/padicValNat/g' DML/Padic.lean > Padic.compat
mv Padic.compat DML/Padic.lean
cp "$here"/*.lean .
# Copy top-level Rapid.lean so `import Rapid` resolves cleanly (no unknown module prefix).
cp "$here/../DML/Rapid.lean" Rapid.lean
for f in P1FibrationDegrees PoleAtVertex PrimeMovingPull; do
    if [[ ! -e "$f.lean" && -e "$here/bridge/$f.lean" ]]; then cp "$here/bridge/$f.lean" "$f.lean"; fi
done
bash "$here/units.sh"
export LEAN_PATH="$deps:$out"
modules=(
         DML.Returns DML.Dense DML.Components DML.Surface DML.Backward DML.Schemes DML.Restriction DML.Height
         DML.Peaks DML.SelectedChain DML.HeightLimit DML.Expanding DML.Sparse CanonicalBound DML.Divided DML.Interpolation
         DML.Padic DML.LocalReturn DML.ResidueCycle DML.Precision DML.AffineCycle DML.History DML.LocalBackward IndependentLift
         UnitCompat UnitPlaces UnitCharts UnitCoordinates UnitSpecialization FiniteTypeUnits LogDependence FiniteAncestors
         RayReflection MonomialValues WeightApprox ValuationLimit BlowupWeights ChartGeneration ExceptionalMatrix ExceptionalGram
         NefApproximation TriangleJets JetDivision DerivationSeparation AlgebraicInvariants SimpleInvariant PairPowers JetRemainder
         BoundedSlope MatrixSpectrum BinaryRoot SliceResultant SliceDegree RankOneFactors OrbitThree GroupDivisionLift
         CubicChartField CurveBirationalRecognition PoleOrderCubic FiniteGroupAction FixedCoverGalois HigherModelsOrdering KodairaHOneVanish P1FibrationDegrees
         PlaneClass PoleAtVertex PrimeMovingPull ReturnCycleLinearAlgebra SkewLinearRecurrence TamePurity UnequalGrowth LangOrbit
         Target Rapid StalkDifference LogPole UniformStates ExceptionalOrder HeavyCoordinate IrrationalWeight
         WeightChart WeightLocus WeightPath ExceptionalPairing NefIntegral BlowupJet TranslatedDivisionLift FiniteGroupActionHelpers
         SimultaneousMarkings ReturnTwoContracting TameLiftCore Residue Normalize Spread StalkDML LogDifferential
         ExceptionalFractions ExceptionalPrime TrailingOrder AffineAxes FieldPartials HomogeneousPull LineSpecialization PlaneCluster
         PolynomialChain PowerRigidity RationalWeight ResidueDirection DualExceptional PlaneHilbert StrictJet FiniteGroupActionUnivar
         ReturnResidueClass Main FormalDisc LogLine ExceptionalRing FractionOrder BinaryPullback FormDerivation
         FormReduction ShiftHomogeneous ChartInjection ClusterConditions MonomialCluster ValuationPair EulerDegree WeightOpen
         CurveRatios PairColength StrictLift FiniteGroupActionUnivarAdd Marked OpenModel PolarizedHeight CurveUnits
         IntegralDerivative BinaryCoprime DirectionNonzero DirectionalTranslation GradientIndependence PrimitiveReduction ClusterSeries JacobianNumerator
         WeightAction WeightShear JetMinimal FiniteGroupActionPderivAdd Remaining EquationElimination DivisorChart LiftEstimate
         LinearApproximation ConeJacobian TranslatedOrder PrimeSlope SaturatedRestrict SeriesIndependent IntegralWeights FiniteGroupActionRigidity
         ClosedVisit DirectCandidate IntegralCurve LocalObstruction SpreadOrbit VisitCurve SmallEquation ChartFractions
         DivisorRestriction TerminalJacobian ColengthStep NefSeries PrimeGap RationalChamber FiniteGroupActionLos FiniteGroupActionRigidityBase
         FiniteGroupActionRigidityGaGm Collision CurveDetection VisitModel ProjectiveEquations ExceptionalConstruction IndependentJacobian JacobianFormula
         OrderCost WeightSpecialization FiniteGroupActionDescent NumericTest RationalCandidate PencilBezout WeightedRelation PointTower
         SaturatedField PrimitiveDirection FiniteGroupActionAssembly NumericFiniteness FieldDescent PencilHeight PencilInterpolation CanonicalEstimate
         CoordinateTower TowerColength TowerCoordinates IrrationalEigen SectionGrowth Puncture PencilDegree AlgebraicInterpolation
         InvariantRatio ValuativeBezout ExceptionalLocalization MonomialBranch TranslatedCharts ProperSections SingularMarks PencilBounds
         RationalPencil ExcessInvariant TerminalJet ChartCollision OpenCurveUnits PencilNorthcott EigenPencil SurfaceCollision
         Specializations PlaneMapAlternative ArithmeticOpen SpecializedPolynomial OrbitReduction SpecializedBounds GoodCycle RationalTests
         SpecializedRoots Place AlgebraicValues WittLift AlgebraicTests LiftedCycle GeneratedTests ReductionSection
         TestExtension StalkReturn WittField GeometricTests RamifiedReturn GeometricBounds StalkCandidate GeneratedEquations
         LocalBudgets SmoothCycle IntegralRatios LocalProjective LocalRoot CriticalCycle LocalIntegral CriticalSpread
         RatioEvaluation BirationalNormal WittBackward SectionHeight ContractedValue Postcritical BackwardCost ContractedCurve
         BirationalDML Wandering InvariantOpen LayerAvoidance Overlap PairDescent SparseRelation OrbitPairs
         Vertical AdmissibleImage LayerIntegral LayerCurve LayerValues LayerCompactification LogTarget ThinBoundary
         LogSurface LayerUnits LogObstruction ThinFibers RepeatedValues EscapingRatios UnitEvaluation FiniteRankObstruction
         UnitRigidity UnitDimension PrimeProducts PrimeBoundary FactorialBoundary IntegralFibers PlaneCoordinates FactorialDML
         GeometricFinite PlaneDescent BiratSupport ProperFibreDescent SectionDynamics PlaneDML PolynomialBadDescent BiratReduction
         RationalProductFibre CanonicalEtale PolynomialCandidate BiratDescent CanonicalOpen AffineLayerPrime ExtensionDim ProjectiveDML
         JacobianPrime AffineLayerBoundary AffineLayerVisits LayerIdealPull SurfaceStatement WanderingPrime BiratStatement CanonicalDML
         DenseReturn FiniteResiduePoints CurveVertices LatePrime CriticalDescent ArithmeticEmbedding BackwardGraph CurveProjection
         CriticalRational SmoothResidue GeometricFiberBound PostcriticalField SmoothSpread PrimeCurve ProjectiveSmoothSpread SmoothAll
         PolarizedBranch FibrationSpread StableOpen OrderedEtale SmoothFibrationSpread JacobianChain SmoothFibrationModel EulerOrder
         WanderingDML PullbackOrder VolumeDerivative ClosedCoordinates ContractedJacobian DvrBound EtaleStratum BranchApproximation
         FactorBound JacobianMultiplicity PowerSubring RatioPower RaySum UnitRootLift BranchPowerUnit CartierCurve
         ApproximateGenerator PrimeEquation NearDivision PreparedParameter EffectiveQuotient MonomialIndex JacobianSum TangentIndex
         HilbertSteps BalancedIndex ProperCut CutGrowth PositiveCurve PullbackBig OrderedBig OrderedThreshold
         OrderedModels OrderedResolution OrderedComponents FiberPower OrderedCover OrderedGeneralType OrderedCurveBound CurvePositivity
         NumericFinitePull TameDerivative SplittingJacobian SplittingSlope ComponentEtale CurveTuple SplittingFamily ThreeCurveCover
         TupleComponent UniformTuples GenericSheets GenericTuple SplitDegree CurveNormalization BranchFractions CurvePoleSaturation
         FlatCurveTarget GenericDegree SmoothCurveRecognition BirationalImageDegree FlatProjection FullSplittingFamily CubicSchemeSmooth NormalizedChain
         SplitSectionsField ChainExclusion SplitCoverImage CurveSectionDifference SplitCoverComponents CurvePoleDimension PointDegree SplitComponentIso
         PointDerivative SplitCoverDistinctComponents CanonicalFloor PrimeChainExclusion TwoPlaces GeometricLayer AffineTwoPlaces PolarizedCandidate
         SurfaceEquations AffinePrimeChain ZeroSamples GeometricSamples InterpolationCut PointSamples GeneratedLifts LayerSamples
         GeneratedSamples LayerDegreeGrowth IteratedBranch FieldIterate PrimeTransport GeneratedClosure GeometricBoundary BranchModel
         FiniteTranscendence BoundaryTransport NumberFieldBranch MarkedModel BranchBaseChange SectionBranchBound StablePlaces AlgebraicDescent
         BoundaryRepeat PolarizedDML BoundaryPeriodWord RepeatedResidue BranchConjugacy RationalVertices NegativeOrbit GeneralTypeBaseDML
         GeneratedAncestors VertexLift NegativeDescentOrbit CurveGeneralTypeChange TwoHeightComparison BoundedAncestors CostNorthcott HeightRatioComparison
         GeneratedCurves ReductionCycleHeight UnequalPolarizedVisits AmpleGapBackward UniformPolarized FiniteCurveProjection AmpleGapAncestors GeneratedSurfaceChain
         UniformExtensions DominantMapFromCurve AmpleGapCurves SurfaceChainModel LocalColength AmpleGapSurfaceChain ChainExclusionModel FibreLength
         AmpleGapChainModel ChainExclusionDML FibreComparison PrimeOrder SingleFibreLength AmpleGapDML BoxLength CurveGraphImage
         PlaceFibres BranchVanishing LengthTruncation SurfaceColength BranchDegree BoundaryContact LengthDecay LengthGap
         ReturningIntersection ValuationIdeal PlaceSubsequence PlaceGrowth InverseDepth VerticalSquare LengthRigidity GapGrowth
         PeriodicLength PeriodicDepth PrimeReturns DepthBlock FiniteExceptions BlockGrowth ThinRamification AlgebraicMultiplicity
         QuadraticSections PolarizedRank ExceptionalFibre CurveTrace TraceComparison PeriodicCurve PeriodicStops StoppedBlock
         WanderingMultiplicity RankOnePrime GeometricDescent AvoidanceDML ExceptionalCycles RankOneDML ExpandingDegree FixedExceptions
         ExceptionalCurve ShortCycle FiniteExceptional AttractionLimit AttractionOrder DivisorUnit ExceptionalObstruction FixedSupport
         FullZero InitialMonomial InvariantExtension ParameterCancel PlaneChart TangentNilpotence UnitWeight FixedGerm
         DivisorFrame GeometricSquare ParameterOrder TangentKernel StalkCoefficients AffineParameter InvariantProjection CubicOrigin
         ExactOrders OrderComparison BranchStalkFacts KernelHyperplane FactorialFrame ExceptionalChange GeometricPrime PrimeIdealChange
         PrimeRamification CubicRange AttractionGrowth BranchMonomial RadialOrder PicardExcision CriticalProjection AsymmetricRange
         MaximalTangent ReturnAttraction BranchContacts BranchTangent BinaryInitial RadialChainRule RadialProducts CyclicPicard
         PicardDecomposition BranchOrderComparison PrimeDescent MaximalFibre PeriodicMaximum BranchBalanced RadialStable RadialQuotient
         PlaneGeometry BiratThreeUnits FibrationLocalDegree PrimeFibre FixedStalk MaximalCycle StalkRank AttractionMultiplicity
         MovingIndex RadialPrime CenteredAxes ChartFunctionField DirectOpen DivisorialEigen HyperplaneDivision LineKernel
         LineParam LineRate LineThrough OpenCandidate PlanePicard PrimeGerm ProjectiveLineDegree SectionChart
         FibrationFibres FibrationLiftRank IdealTransport PrimeAscent LineFullOrder FullCycles MovingBranch RadialPull
         GenericAxes ExceptionalSeed FormCommonZeros PointedLinearAlgebra LineCoordinates PlaneMultiplier PrimeSupport LineImageDegree
         LinearPencil StandardP1Cut FibrationFibreDegree FibrewiseIsoCriterion FibrationDegreeProduct AttractionChange AxisGeneration PlaneForms
         PointedProjectiveAction LineEquation PlaneTower DirectionCritical DirectionMap PencilVanishing DefectChange ExtensionEquivalence
         LocalLengthChange MaximalBranch FormBaseFree SectionForms PointedProjectiveLine LineTower PlaneChange PlanePointDescent
         ProductCriticalMap LineIncidence DefectPlaneChange AbsoluteDML ContractionVisits AttractionDML CenteredAction LineTowerOver
         PlaneDegreeChange PlaneObstruction PlaneTowerMap UnequalOrbitGeometry FullAttraction LineJets LinePlaces ProjectionForms
         TransversalLine ContractionOpenTransfer GeneralTypeBaseChangeDML SurjectiveFieldDML FormField LineTowerFinitelyGenerated PlaneUniformChain PlaneField
         PlaneBoundaryDescent IrredGenericHeight PencilDegreeMap PointOrderStep LinearSectionChange PencilGerm PointDirection RayCoordinates
         VectorCenter SectionCurve GeneralTypeBaseField LayerVertices PlaneAvoidance UnequalRationalOrbit DirectionDegree IncidentOrder
         LineFibre PencilVertex PuncturedPlane RayOrder PointOrderGrowth LinearFlow LinearRows PowerSupport
         MarkedVertices PlaneWandering PeriodicCurveVisits LineEtaleIdeal LineGerm PencilOpen PencilProjection ProjectiveExt
         DownDegree CommonPlaneFinite InvariantCurvePower PlaneEigenInput PlaneMarkedLift PlaneWitness PeriodicProductVisits TangentLine
         ProjectionExists PairEtale ProjectionFibre SectionObstruction PrimitiveTriple ParameterBase StalkCoordinates PlaneClosed
         SwapProductVisits QuadraticPencil RadialCoprime RadialParameters ProjectionDynamics PairDivisor VerticalFibre ParameterForms
         StalkCost StalkFraction PlaneReduction UnequalProductRational PencilBase PairDegree NormalizedIdentity SubstInjective
         ShortSection ValuationCentre PlanePower DirectionCardinality DistinctSpecialization ExtendProjection HorizontalDegree InvariantDirections
         VerticalOrbit VerticalRamification OrderedDirections ReducedPencil SmallFibreSection DivisorialRigidity PlaneAttraction PencilCount
         HorizontalMap LinesInClosed ProjectionJet RadialDerivation SecantDegree BaseTrace PencilIdentity PrimitivePullback
         ChartDominance PlaneMaximalPoint CurveMapCanonical PencilSingleton VerticalCritical SplitDirections InvariantDirection PrimeGradient
         ChartCriterion ClosedAttraction ExceptionalDirections RadialPreimage TraceExclusion DirectionTransport PrimeDegreeBound ExceptionalInjection
         QuadraticObstruction PencilFrame RadialTarget FibrationSpecialization NumericChainRelation PencilTrace VectorGerm FourFactors
         FiniteChartTest RateCriterion MovingKernel RadialFactors FibrationTrace PencilSeparate ConstantDirection RadialCritical
         RaySimple FibrationSeparation PencilExclusion PlaneDirections PencilOrder PencilUniform LinearTransport RayPullBound
         PencilBranch PlaneChainFailure ConicBasis ConicRank DirectionBracket ExtremeKernel GeneralizedDirections LeftEigenform
         LinearIterates SegreForms ChainDefect PlanePencilReduction ConicNormal LinearPatch SingleWeight PolynomialWeights
         SpectrumTransport SegreDiagonal SegreResultant SegreScale FullOrderDML PencilResidual ConicTransport ShiftDirection
         SegreFactors DefectAscent PlaneOrbitLift SegreCover ExtremeWeight SegreObstruction FullPlaneCriterion RegularPolynomial
         SpectralPower QuadraticField PlaneOrderUniform LinearObstruction PlaneReturnObstruction NormalizedTransport DivisorialPencil PencilIterates
         EigenObstruction FullChart ChartReturn PlaneChartObstruction InvariantPrimeReturn PrimePullbackOrder GeneralMovingPrime PlanePrimeForm
         GeneralPrimeIso AffineLiftOrbit ReducedPrimeForm NegativeStep PrimePowerIdentity CriticalSquareFactor MovingSupport WanderingDeterminant
         InvariantLowDegree PlaneThreeCases ClosedPrimeFailure ConicExclusion DirectMarked InvariantOpenChain InvariantFactors LinePowerForm
         TwoPrimeBound AffineLineReduction DescendLinearFailure FiniteCoefficients LineKernelPower LineRamification ReturningLines PlaneDichotomy
         ExcessOnLine LineIdealBound LinePairGerms MovingBoundaryPower PlaneAlternatives PeriodicCentres LineFullCycle NonlinearLayer
         RayFactorisation LineChainObstruction FullTransverse PullRayList RayCancellation RayPairOrder BoundaryCycles LinePointLength
         MovingTransverse RayDegree RayExcess ExcessChange RayGapStep LineExcessDescent HighRay LineField
         LineAttraction MarkedWitness MaxRayGap PlaneMarkedAlternatives ExcludeFullCentre ReturnDefect TransverseBound TwoLineOrder
         ReturnTransport AllTransverse LineStrictDescent DegreeMultiplicity LineReturnDML AdjacentContacts StrictCycles SharpContact
         StrictDirections ReturningLineDML PlaneStrictAlternatives StrictMultiplicity BranchResidue BranchValueStep ZeroDirection ResidueCycle
         ContactMinimum CurveExceptions MovingCoefficients StableCentres TransverseChange TransverseCoefficients TwoBoundaries WeightedTransfer
         MovingContact CurveRamificationOrder MovingScale ZeroCycleChange SwapPlaces TwoMultiplicity MovingWeighted WeightedStep
         MovingMultiplicity FibrationExceptions ThreeFibres VerticalWeight BoundaryFrame CriticalInteger TwoChainBound WeightedContact
         SwapStep CanonicalCurveEtale FibrationSmallBranch SmoothFibrationExclusion VerticalCut FrameIndependence SwapExclusion FiniteFlatDegreeComposition
         GeneratedFibrationDML SmoothFibreData VerticalPicard CriticalNormalization FrameOrder FrameTransport ProductCoverDegree FibrationBaseFactor
         FibrewiseIsoCurve P1VerticalCut MovingFibre WeightedOrder OriginalBoundary CurveSection NumericFibrationExclusion P1Polarization
         BoundaryObstructionChange GenericCurveSection NonPCFFibrationDML PrescribedLines FailingExtension BoundaryCriterion BoundaryArithmetic LineCycleCap
         PermutationChange AlternatingArithmetic TwoLineExclusion AlternatingPolynomial QuadraticPair AlternatingDependence UniqueReturningPrime QuadraticReturning
         QuadraticBoundary GeometricQuadratic AxisPath AxisRay ResidueNoncancel SingletonGeometry SlowAttraction WeightedChartValues
         CrossingFibre FullCycleOrder SingleLineExists AxisTransverse NoTripleCross TransverseLinear InvariantLineChart MovingParameters
         RayOrderStep TriangleCover AsymmetricPull MovingParameterUnit TransverseTwo TriangleOrder AsymmetricExclusion OrbitPairGeometry
         QuadraticAlignment QuadraticOriginal QuadraticUniform QuadraticEigenvaluation OriginalMarkedChain BoundaryLabels MarkedRamification MovingBranchValue
         MovingFrames SystemLabels MovingResidueBound MovingResidueTransport MovingWeightedChain TwoLabelArithmetic FullPlaceBound LabelConjugacy
         MovingResidues TwoLabelDependence MovingResidueCycle MovingMultiplicityStrict StrictMovingResidue MovingDegreeStrict BoundarySystem SystemArithmetic
         SystemBaseChange SystemIndependence SystemOrder SystemObstruction QuadraticSystemArithmetic SystemCriterion QuadraticResidueTest GeometricResidueArithmetic
         PrimeIntersectionSign ContractReturn NegativeUnique BiratPicardInjective NegativePrimeOrbit ContractionPicard GenericFibreFrames NegativePolarization
         InvariantPrimeClosure BiratOneStep RelativeGenericPicard NegativeCurvePeriod GenericSectionGenerator NegativeContraction PolarizedContraction ContractionMargin
         DescendedPositivity NegativeSectionDegree PCFSurfaceDML SurfaceIntersection DescendedMargin NegativeFibreDegree FormalBallDML PlaneUniformityDML
         SurfaceIntersectionPairing GenericSectionCut TameLiftDML ValuationTreeSkew EffectivePrimePresentation IntersectionDifference RelativePicard SectionP1Comparison
         TameLiftLocal ValuationTreeCoords AmpleIntersection ZeroIntersectionDML IntersectionSectionFormula P1CyclicChart VerticalCriticalFibre PointedRelativePicard
         TameLiftBall ValuationTreeOrbit CompleteIntersection P1DegreeLineIso PCFVerticalPrime ProductFibrePrime PointedRelativePicardCyclic FormalBallDML2
         FormalBallEvalDML ValuationTreeEigen FlatCut ProductPrimeOrbit RelativePicardP1 CurveChainReductionDML BertiniIntersection CurveDegreeFieldChange
         ReducedCartierPrime CurveGeneratedDegree ProductFieldDML FormalBallDeepDML IntersectionProjection SurfaceBignessHeight ReducedCartierPresentation GeometricCurveAmpleness
         ProductPCF CurveTargetsDML FibrationActualDegree IntersectionProjectionFormula GeometricCurveDegrees ProductPCFCriterion RuledFibreDegreeOne FibreNumericalClass
         FiniteSurfaceProjection IterateDynamicalDegree PrimeSelfProjection CurveHeightSteps FibreDegreeFactor PolarizedFibrationDegrees RelativeCanonicalFibre RelativeNumericalSpan
         CurveHeightRatio UnequalDegreeVisits FibrationHeight NonPCFAutoDegree P1SquareMap FibreIntersectionDegree NegativeSectionP1 NegativeSectionPolarized
         RelativeNumericTwist RelativeNumericalBasis ChoosingReductionCycle UnequalDegreeRationalOrbit CartierCriterion PartialFibersLowFunction LineTowerPolarized P1CanonicalDegree
         P1DegreeOneIso CurveMapDegreeScaling NumericCurvePull RelativeFactor UnequalDegreeProductRational BlowupClasses PartialFibersMonodromy LineDynamicSquare
         RelativeCanonicalIntersection P1FieldChange PointedP1MapIso BoundedFamily HodgeIndex NumericPullbackScaling HorizontalPositive NegativeRuling
         RulingVerticalFactor ThreeSectionsMap CurveDegreeBaseMap CanonicalLiftTrace LinePolarizedDescent RelativeCanonicalNumerics RelativeSectionDerivative P1FieldChangeDegree
         BoundedFamilyMain ExpandHeight BiratTheorem NegativeSectionNumeric NumericIterateDegrees RelativeAmpleGap PCFNegativeBranch NegativeRulingPolarized
         RelativeProductChange SectionFibreMapIso SectionPairIntersection UnequalDegreeProductBaseChange SectionDerivativeGenerator P1GeometricIntegral BFM_CurveVanish BFM_P1Vanish
         ExpandingRationalBridge BiratMorphismDML OrderedBigNumeric PeriodicCurveNumeric SplitDegreeNumeric RelativeTwistClass GeneratedPCFNegativeDML FiniteCurveReducedChange
         RuledFibreChange SectionProductFibreIso SectionProductNonnegative UnequalDegreeProductScheme SectionEquationBasis BFM_CurveVanish2 ExpandingRationalDML OpenSurfaceReduction
         OrderedModelsNumeric PeriodicStopsNumeric SplitCurveCover RuledGenericSquare ThreeSectionsProductIso UnequalDegreeProductTower PrimeSectionEquationBasis BoundedFamilyClosure
         ExpandingHeightChain ChainExclusionNumeric WanderingMultiplicityNumeric SplitCurveCoverComponents SectionBaseChangeSquare FibreIsoBaseIso SectionMapConstant UnequalDegreeProductField
         RelativeVolumeLeibniz RapidDML ExpandingBridgeClose PrimeChainExclusionNumeric ThreeSectionsTrivialization FiniteGroupKernel GeomIntegralDescent RelativeSectionGluing
         FibrationSmallBranchNumeric ProductSectionClass SectionConstantsDistinct IsogenyDominatesDivision FieldAmalgam PrimeSectionAdjunction ProductMapSplit GoodIsogenyDivision
         GeomFieldDescent SectionAdjunctionIntersection ProductAmple FiniteEtaleCoverLift GeomIntegralFieldReflection RelativeAnticanonical SectionSelfFieldChange ProductAmpleGap
         ProperGroupPointed GeomSourceIso RelativeXiNef ProductDegreeScaling ProperGroupTranslation GeomIntegralSquare RelativeCanonicalCoordinates EqualProductNoChain
         SchemeEtaleCoverLift MinimalSurfaceReduction SmoothPairModel RelativeCanonicalAction GeneralSchemeEtaleLift SmoothProjectiveSurfaceDML ProductModelSquare RelativeCanonicalFiniteDML
         RuledNumericalPolarization SchemeEtaleCoverMaps P1ProductFieldChange ProductGeometricIntegral ProductModelDynamics UnequalDegreeProductAll EllipticRuledFiniteDML RelativeCriticalCanonical
         ZeroCanonicalDisjoint RuledPolarization SchemeEtaleCoverOver P1ProductFieldLine P1ProductFieldDegree EtaleP1ProductFG P1ProductNonPCF UnequalDegreeProductSymmetric
         RuledPCFFiniteZero ZeroCanonicalHorizontal RuledPolarizationCanonical RuledPullCoordinates IsoSchemeEtaleCoverLift CurveP1JointStage P1PairFieldChange P1ProductBaseMapDML
         EllipticProductCoverDML NegativeHorizontal ZeroCanonicalCover RuledP1NonPCF CurveP1EtaleModel P1PairSchemeFG EtaleP1ProductField EllipticProductCoverDegrees
         RuledCoverSections ThreeZeroPrimes GeneratedNegativeNumericDML P1PairBaseMapDML EqualP1ProductModelDML NegativeSectionRecognition ProductMissingSection GeneratedNegativeRulingDML
         P1PairFieldFG EtaleP1ProductAll NegativeSectionUnique RuledCoverEtale NegativeRulingNumericField P1PairFieldAll NegativeSectionAffineComplement RulingTwoIterates
         ZeroCanonicalEtale NegativePrimeRulingDML ZeroCanonicalTrivialization RuledMapLift EtaleCoverCanonical EllipticRuledCoverMap EtaleP1CoverIso EllipticRuledLiftDML
         EllipticRuledUnequalLift TrivialCoverRefinement RuledProductOfIsoCover SkewLinearDML GroupCoverRefinedLift RuledProductFieldDML EqualDegreeDML GroupRuledCoverDML
         RuledP1InfiniteZero QuasiProjectiveSurfaceDML RationalSurfaceDML RuledP1Alternative Check RuledSurfaceReduction NegativeSectionDML FullPaperDML
         AllSevenTheorems
)

for m in "${modules[@]}"; do
    path=${m//.//}
    lean -DwarningAsError=true -o "$path.olean" "$path.lean"
    echo "built $m"
done

# Axiom audit for legacy Check.lean (all original DML theorems).
lean -DwarningAsError=true Check.lean > "$out/check_axioms.log" 2>&1
raw=$(cat "$out/check_axioms.log")
report=$(awk '/^ / {line = line $0; next} NR > 1 {print line} {line=$0} END {print line}' <<< "$raw")
printf '%s\n' "$report"
if grep -Ev "^'[^']+' (does not depend on any axioms|depends on axioms: \[propext(, Classical\.choice)?(, Quot\.sound)?\])$" <<< "$report"; then
    echo "ERROR: unexpected axiom in Check.lean" >&2
    exit 1
fi
test "$(grep -c 'axioms' <<< "$report")" = "$(grep -c '^#print axioms' Check.lean)"

# Axiom audit for unified AllSevenTheorems (all 19 exported theorems + key fix theorems).
cat > AuditAllSeven.lean << 'AUDIT_EOF'
import AllSevenTheorems

#print axioms DML.AllSevenTheorems.all_theorem_1_1
#print axioms DML.AllSevenTheorems.all_theorem_1_1_of_sharpBridges
#print axioms DML.AllSevenTheorems.all_theorem_1_2
#print axioms DML.AllSevenTheorems.all_theorem_1_3
#print axioms DML.AllSevenTheorems.all_theorem_1_3_all_cases
#print axioms DML.AllSevenTheorems.all_section16_lem_action
#print axioms DML.AllSevenTheorems.all_section16_th_rat_part3
#print axioms DML.AllSevenTheorems.all_theorem_1_4
#print axioms DML.AllSevenTheorems.all_theorem_1_4_surjective
#print axioms DML.AllSevenTheorems.all_corollary_pcfall
#print axioms DML.AllSevenTheorems.all_corollary_pcfall_surjective
#print axioms DML.AllSevenTheorems.all_theorem_1_5
#print axioms DML.AllSevenTheorems.all_theorem_1_5_uniformity_of_fj
#print axioms DML.AllSevenTheorems.all_theorem_1_6
#print axioms DML.AllSevenTheorems.all_theorem_1_7
#print axioms DML.AllSevenTheorems.all_theorem_1_7_smooth_pcf_polarized
#print axioms DML.AllSevenTheorems.all_theorem_1_7_dim_le_one
#print axioms DML.AllSevenTheorems.all_theorem_1_7_smooth_pcf_polarized_dim_le_two
#print axioms DML.AllSevenTheorems.all_seven_theorems_unconditional_summary
#print axioms DML.FullPaper.fieldDML_of_rationalExtension
#print axioms DML.FullPaper.paper_theorem_1_1
#print axioms DML.FullPaper.paper_theorem_1_2
#print axioms DML.FullPaper.paper_all_unconditional_summary
#print axioms DML.RationalSurface.rationalFieldDML_id_no_counterexample
#print axioms DML.RationalSurface.linear_growth_not_isBoundedOrQuadraticGrowth
#print axioms DML.RationalSurface.theorem_1_3_case_exhaustion
#print axioms DML.Ruled.ruled_no_negative_dml
#print axioms DML.CurveTargets.char0_to_formalBall_impossible
#print axioms DML.CurveTargets.integralModel_formalBall_nonvacuous
#print axioms DML.CurveTargets.integralModel_disc_nonvacuous
#print axioms DML.CurveTargets.curve_targets_normal_schemeDML_of_inputs
AUDIT_EOF

lean -DwarningAsError=true AuditAllSeven.lean > "$out/all7_axioms.log" 2>&1
raw7=$(cat "$out/all7_axioms.log")
report7=$(awk '/^ / {line = line $0; next} NR > 1 {print line} {line=$0} END {print line}' <<< "$raw7")
printf '%s\n' "$report7"
if grep -Ev "^'[^']+' (does not depend on any axioms|depends on axioms: \[propext(, Classical\.choice)?(, Quot\.sound)?\])$" <<< "$report7"; then
    echo "ERROR: unexpected axiom in AllSevenTheorems" >&2
    exit 1
fi
test "$(grep -c 'axioms' <<< "$report7")" = "$(grep -c '^#print axioms' AuditAllSeven.lean)"

# Kernel replay verification via leanchecker on ALL 1321 modules (including Rapid and AllSevenTheorems).
for m in "${modules[@]}"; do
    leanchecker -v "$m" > "$out/lc_${m}.log" 2>&1
    echo "PASS $m"
done
echo "ALL ${#modules[@]} MODULES BUILT, AXIOM-AUDITED, AND LEANCHECKER-VERIFIED."
