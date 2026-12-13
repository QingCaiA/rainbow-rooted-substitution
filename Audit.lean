import Rainbow
import Lean
open Lean
set_option pp.funBinderTypes true

#print Rainbow.mass
#print Rainbow.Graph.Copy
#print Rainbow.Graph.Universal
#print Rainbow.Matches
#print Rainbow.ChainRate.loose
#print Rainbow.Long.Run
#print Rainbow.Long.Clear
#print Rainbow.Long.Supply
#print Rainbow.Graph.Connected
#print Rainbow.PruneRank.Hub
#print Rainbow.PruneRank.Linear
#print Rainbow.Ranks.Law
#print Rainbow.Ranks.Start
#print Rainbow.Ranks.start
#print Rainbow.Ranks.EvenScale.quota
#print Rainbow.Ranks.EvenScale.Stock
#print Rainbow.Ranks.EvenScale.centres
#print Rainbow.Spectrum.Square
#print Rainbow.Spectrum.Deep
#print Rainbow.Spectrum.deepSet
#print Rainbow.Spectrum.FewEdges
#print Rainbow.Spectrum.Forest
#print Rainbow.Spectrum.Profile
#print Rainbow.Spectrum.Profile.vertices
#print Rainbow.Spectrum.Profile.atArm
#print Rainbow.Spectrum.Profile.Edge
#print Rainbow.Spectrum.Profile.Twin
#print Rainbow.Spectrum.Profile.Full
#print Rainbow.Spectrum.Profile.Bounded
#print Rainbow.Spectrum.EvenLaw
#print Rainbow.Ranks.quota
#print Rainbow.Ranks.bulk
#print Rainbow.Ranks.size
#print Rainbow.Ranks.ceiling
#print Rainbow.Substitution.Supported
#print Rainbow.Substitution.Fork
#print Rainbow.Substitution.level
#print Rainbow.Substitution.Conflict
#print Rainbow.Substitution.OrderedSquare
#print Rainbow.Substitution.scale
#print Rainbow.Substitution.Reservoirs
#print Rainbow.Substitution.Closed
#print Rainbow.Substitution.Fit
#print Rainbow.Substitution.height
#print Rainbow.Substitution.Frame
#print Rainbow.Substitution.power
#print Rainbow.Substitution.Exact
#print Rainbow.Substitution.Silent
#print Rainbow.Substitution.Apart
#print Rainbow.Substitution.EndPoint
#print Rainbow.Substitution.bundle
#print Rainbow.Substitution.port
#print Rainbow.Substitution.value
#print Rainbow.Substitution.divisor
#print Rainbow.Substitution.factor
#print Rainbow.Substitution.HasPower

#check Rainbow.Ranks.EvenScale.team
#print axioms Rainbow.Ranks.EvenScale.team

#check Rainbow.Ranks.EvenScale.root
#print axioms Rainbow.Ranks.EvenScale.root

#check Rainbow.Ranks.EvenScale.enlargeRun
#print axioms Rainbow.Ranks.EvenScale.enlargeRun

#check Rainbow.Ranks.EvenScale.enlargeSupply
#print axioms Rainbow.Ranks.EvenScale.enlargeSupply

#check Rainbow.Ranks.EvenScale.mem_centres
#print axioms Rainbow.Ranks.EvenScale.mem_centres

#check Rainbow.Ranks.EvenScale.abundance
#print axioms Rainbow.Ranks.EvenScale.abundance

#check Rainbow.Ranks.EvenScale.force
#print axioms Rainbow.Ranks.EvenScale.force

#check Rainbow.Nested.repeatCost
#print axioms Rainbow.Nested.repeatCost

#check Rainbow.Nested.alignAt
#print axioms Rainbow.Nested.alignAt

#check Rainbow.Ranks.Fans.firm
#print axioms Rainbow.Ranks.Fans.firm

#check Rainbow.Ranks.near
#print axioms Rainbow.Ranks.near

#check Rainbow.any_budget
#print axioms Rainbow.any_budget

#check Rainbow.Substitution.varied
#print axioms Rainbow.Substitution.varied

#check Rainbow.Substitution.attach
#print axioms Rainbow.Substitution.attach

#check Rainbow.Layer.bands
#print axioms Rainbow.Layer.bands

#check Rainbow.Cascade.bank
#print axioms Rainbow.Cascade.bank

#check Rainbow.Cascade.payments
#print axioms Rainbow.Cascade.payments

#check Rainbow.choose_block
#print axioms Rainbow.choose_block

#check Rainbow.Ranks.continueAt
#print axioms Rainbow.Ranks.continueAt

#check Rainbow.Ranks.cutFirst
#print axioms Rainbow.Ranks.cutFirst

#check Rainbow.Ranks.delay
#print axioms Rainbow.Ranks.delay

#check Rainbow.Ranks.makeBoard
#print axioms Rainbow.Ranks.makeBoard

#check Rainbow.Ranks.Board.lists
#print axioms Rainbow.Ranks.Board.lists

#check Rainbow.Long.Legal.flip
#print axioms Rainbow.Long.Legal.flip

#check Rainbow.Long.stepEdge
#print axioms Rainbow.Long.stepEdge

#check Rainbow.Bouquets.mono
#print axioms Rainbow.Bouquets.mono

#check Rainbow.petal_card
#print axioms Rainbow.petal_card

#check Rainbow.Bouquets.info
#print axioms Rainbow.Bouquets.info

#check Rainbow.Bouquets.cyclic
#print axioms Rainbow.Bouquets.cyclic

#check Rainbow.Bouquets.oriented
#print axioms Rainbow.Bouquets.oriented

#check Rainbow.glue_injection
#print axioms Rainbow.glue_injection

#check Rainbow.glue_maps
#print axioms Rainbow.glue_maps

#check Rainbow.extend_petal
#print axioms Rainbow.extend_petal

#check Rainbow.Bouquets.extend
#print axioms Rainbow.Bouquets.extend

#check Rainbow.place_bouquets
#print axioms Rainbow.place_bouquets

#check Rainbow.two_petals
#print axioms Rainbow.two_petals

#check Rainbow.separated_petals
#print axioms Rainbow.separated_petals

#check Rainbow.bridged_rings
#print axioms Rainbow.bridged_rings

#check Rainbow.Ranks.Linked.symm
#print axioms Rainbow.Ranks.Linked.symm

#check Rainbow.Ranks.Board.hit
#print axioms Rainbow.Ranks.Board.hit

#check Rainbow.Ranks.Linked.diff
#print axioms Rainbow.Ranks.Linked.diff

#check Rainbow.Ranks.Group.link
#print axioms Rainbow.Ranks.Group.link

#check Rainbow.scale_large
#print axioms Rainbow.scale_large

#check Rainbow.budget_of_divisors
#print axioms Rainbow.budget_of_divisors

#check Rainbow.eventual_strong
#print axioms Rainbow.eventual_strong

#check Rainbow.eventual_budget
#print axioms Rainbow.eventual_budget

#check Rainbow.square_budget
#print axioms Rainbow.square_budget

#check Rainbow.Substitution.payFirst
#print axioms Rainbow.Substitution.payFirst

#check Rainbow.Substitution.nextJoint
#print axioms Rainbow.Substitution.nextJoint

#check Rainbow.Substitution.runWidth
#print axioms Rainbow.Substitution.runWidth

#check Rainbow.Substitution.populationBound
#print axioms Rainbow.Substitution.populationBound

#check Rainbow.Substitution.emptySquare
#print axioms Rainbow.Substitution.emptySquare

#check Rainbow.ChainRate.cross_find
#print axioms Rainbow.ChainRate.cross_find

#check Rainbow.ChainRate.disagree
#print axioms Rainbow.ChainRate.disagree

#check Rainbow.Ranks.compareAt
#print axioms Rainbow.Ranks.compareAt

#check Rainbow.Ranks.excluded
#print axioms Rainbow.Ranks.excluded

#check Rainbow.Substitution.Apart.sub
#print axioms Rainbow.Substitution.Apart.sub

#check Rainbow.Substitution.Apart.side
#print axioms Rainbow.Substitution.Apart.side

#check Rainbow.Substitution.Apart.none
#print axioms Rainbow.Substitution.Apart.none

#check Rainbow.Substitution.Apart.few
#print axioms Rainbow.Substitution.Apart.few

#check Rainbow.Substitution.larger
#print axioms Rainbow.Substitution.larger

#check Rainbow.Substitution.Frame.light
#print axioms Rainbow.Substitution.Frame.light

#check Rainbow.Substitution.Frame.liftHeld
#print axioms Rainbow.Substitution.Frame.liftHeld

#check Rainbow.Substitution.Frame.splice
#print axioms Rainbow.Substitution.Frame.splice

#check Rainbow.Substitution.Frame.equal
#print axioms Rainbow.Substitution.Frame.equal

#check Rainbow.Substitution.Frame.dominates
#print axioms Rainbow.Substitution.Frame.dominates

#check Rainbow.Substitution.combine
#print axioms Rainbow.Substitution.combine

#check Rainbow.Nested.meet
#print axioms Rainbow.Nested.meet

#check Rainbow.Nested.noClean
#print axioms Rainbow.Nested.noClean

#check Rainbow.bridge_bad
#print axioms Rainbow.bridge_bad

#check Rainbow.Substitution.unfold_level
#print axioms Rainbow.Substitution.unfold_level

#check Rainbow.Substitution.isHub
#print axioms Rainbow.Substitution.isHub

#check Rainbow.Substitution.ofDeep
#print axioms Rainbow.Substitution.ofDeep

#check Rainbow.Substitution.close
#print axioms Rainbow.Substitution.close

#check Rainbow.Substitution.ordered
#print axioms Rainbow.Substitution.ordered

#check Rainbow.Substitution.ripple
#print axioms Rainbow.Substitution.ripple

#check Rainbow.Substitution.upper
#print axioms Rainbow.Substitution.upper

#check Rainbow.Nested.Few.add
#print axioms Rainbow.Nested.Few.add

#check Rainbow.Nested.Few.imp
#print axioms Rainbow.Nested.Few.imp

#check Rainbow.Nested.Few.bound
#print axioms Rainbow.Nested.Few.bound

#check Rainbow.Nested.Few.swap
#print axioms Rainbow.Nested.Few.swap

#check Rainbow.Nested.rows
#print axioms Rainbow.Nested.rows

#check Rainbow.Nested.MapCap.rest
#print axioms Rainbow.Nested.MapCap.rest

#check Rainbow.Nested.liftPairs
#print axioms Rainbow.Nested.liftPairs

#check Rainbow.Nested.mentionsSum
#print axioms Rainbow.Nested.mentionsSum

#check Rainbow.Nested.mutualCost
#print axioms Rainbow.Nested.mutualCost

#check Rainbow.Ranks.labels_pos
#print axioms Rainbow.Ranks.labels_pos

#check Rainbow.Ranks.inflated
#print axioms Rainbow.Ranks.inflated

#check Rainbow.Ranks.counted
#print axioms Rainbow.Ranks.counted

#check Rainbow.Ranks.qle
#print axioms Rainbow.Ranks.qle

#check Rainbow.Ranks.rowsWide
#print axioms Rainbow.Ranks.rowsWide

#check Rainbow.Ranks.crowd
#print axioms Rainbow.Ranks.crowd

#check Rainbow.Ranks.thinUnion
#print axioms Rainbow.Ranks.thinUnion

#check Rainbow.mem_pairs
#print axioms Rainbow.mem_pairs

#check Rainbow.mem_nbr
#print axioms Rainbow.mem_nbr

#check Rainbow.mass_mono
#print axioms Rainbow.mass_mono

#check Rainbow.Caps.sub
#print axioms Rainbow.Caps.sub

#check Rainbow.mass_sum
#print axioms Rainbow.mass_sum

#check Rainbow.mass_le
#print axioms Rainbow.mass_le

#check Rainbow.mass_bound
#print axioms Rainbow.mass_bound

#check Rainbow.mass_rows
#print axioms Rainbow.mass_rows

#check Rainbow.across
#print axioms Rainbow.across

#check Rainbow.degree_bound
#print axioms Rainbow.degree_bound

#check Rainbow.mass_drop
#print axioms Rainbow.mass_drop

#check Rainbow.remove_loss
#print axioms Rainbow.remove_loss

#check Rainbow.Layer.cross_square
#print axioms Rainbow.Layer.cross_square

#check Rainbow.Ranks.EvenScale.counted
#print axioms Rainbow.Ranks.EvenScale.counted

#check Rainbow.Ranks.EvenScale.qle
#print axioms Rainbow.Ranks.EvenScale.qle

#check Rainbow.Ranks.EvenScale.rowsWide
#print axioms Rainbow.Ranks.EvenScale.rowsWide

#check Rainbow.Ranks.EvenScale.crowd
#print axioms Rainbow.Ranks.EvenScale.crowd

#check Rainbow.Ranks.EvenScale.Group.link
#print axioms Rainbow.Ranks.EvenScale.Group.link

#check Rainbow.charge
#print axioms Rainbow.charge

#check Rainbow.square_delete
#print axioms Rainbow.square_delete

#check Rainbow.forbidden_clean
#print axioms Rainbow.forbidden_clean

#check Rainbow.find_red
#print axioms Rainbow.find_red

#check Rainbow.cycle_delete
#print axioms Rainbow.cycle_delete

#check Rainbow.PruneRank.Peels.flip
#print axioms Rainbow.PruneRank.Peels.flip

#check Rainbow.PruneRank.loose_sym
#print axioms Rainbow.PruneRank.loose_sym

#check Rainbow.PruneRank.joint
#print axioms Rainbow.PruneRank.joint

#check Rainbow.PruneRank.Hub.other
#print axioms Rainbow.PruneRank.Hub.other

#check Rainbow.PruneRank.joint_only
#print axioms Rainbow.PruneRank.joint_only

#check Rainbow.PruneRank.along
#print axioms Rainbow.PruneRank.along

#check Rainbow.PruneRank.span
#print axioms Rainbow.PruneRank.span

#check Rainbow.PruneRank.loose_exact
#print axioms Rainbow.PruneRank.loose_exact

#check Rainbow.PruneRank.loose_cutoff
#print axioms Rainbow.PruneRank.loose_cutoff

#check Rainbow.PruneRank.center
#print axioms Rainbow.PruneRank.center

#check Rainbow.PruneRank.center_map
#print axioms Rainbow.PruneRank.center_map

#check Rainbow.Ranks.direct
#print axioms Rainbow.Ranks.direct

#check Rainbow.Ranks.fixedRanks
#print axioms Rainbow.Ranks.fixedRanks

#check Rainbow.double_bound
#print axioms Rainbow.double_bound

#check Rainbow.targets_cover
#print axioms Rainbow.targets_cover

#check Rainbow.layer_nested
#print axioms Rainbow.layer_nested

#check Rainbow.layer_sub
#print axioms Rainbow.layer_sub

#check Rainbow.layer_next
#print axioms Rainbow.layer_next

#check Rainbow.place_forest
#print axioms Rainbow.place_forest

#check Rainbow.layer_mass
#print axioms Rainbow.layer_mass

#check Rainbow.layer_supply
#print axioms Rainbow.layer_supply

#check Rainbow.embed_pseudoforest
#print axioms Rainbow.embed_pseudoforest

#check Rainbow.ring_next
#print axioms Rainbow.ring_next

#check Rainbow.Rings.info
#print axioms Rainbow.Rings.info

#check Rainbow.ForestOver.info
#print axioms Rainbow.ForestOver.info

#check Rainbow.ForestOver.mono
#print axioms Rainbow.ForestOver.mono

#check Rainbow.one_ring
#print axioms Rainbow.one_ring

#check Rainbow.Graph.degree_two
#print axioms Rainbow.Graph.degree_two

#check Rainbow.Graph.find_cycle
#print axioms Rainbow.Graph.find_cycle

#check Rainbow.Graph.Circuit.sub
#print axioms Rainbow.Graph.Circuit.sub

#check Rainbow.Graph.Circuit.arc
#print axioms Rainbow.Graph.Circuit.arc

#check Rainbow.Graph.Circuit.two
#print axioms Rainbow.Graph.Circuit.two

#check Rainbow.Graph.Circuit.neighbors
#print axioms Rainbow.Graph.Circuit.neighbors

#check Rainbow.Graph.Circuit.exhaust
#print axioms Rainbow.Graph.Circuit.exhaust

#check Rainbow.Graph.Circuit.avoid
#print axioms Rainbow.Graph.Circuit.avoid

#check Rainbow.Graph.orient_regular
#print axioms Rainbow.Graph.orient_regular

#check Rainbow.Graph.orient
#print axioms Rainbow.Graph.orient

#check Rainbow.Graph.oriented
#print axioms Rainbow.Graph.oriented

#check Rainbow.cyclic_copy_ring
#print axioms Rainbow.cyclic_copy_ring

#check Rainbow.RingSupply.spare
#print axioms Rainbow.RingSupply.spare

#check Rainbow.tint_eq
#print axioms Rainbow.tint_eq

#check Rainbow.place_rings
#print axioms Rainbow.place_rings

#check Rainbow.Layer.bad_total
#print axioms Rainbow.Layer.bad_total

#check Rainbow.Layer.spill_bound
#print axioms Rainbow.Layer.spill_bound

#check Rainbow.Layer.energy
#print axioms Rainbow.Layer.energy

#check Rainbow.ChainRate.almost_same
#print axioms Rainbow.ChainRate.almost_same

#check Rainbow.ChainRate.exchange
#print axioms Rainbow.ChainRate.exchange

#check Rainbow.Substitution.HasPower.le
#print axioms Rainbow.Substitution.HasPower.le

#check Rainbow.Substitution.Exact.unique
#print axioms Rainbow.Substitution.Exact.unique

#check Rainbow.Substitution.denominator
#print axioms Rainbow.Substitution.denominator

#check Rainbow.Substitution.excluded
#print axioms Rainbow.Substitution.excluded

#check Rainbow.Substitution.reciprocalStep
#print axioms Rainbow.Substitution.reciprocalStep

#check Rainbow.Substitution.successor
#print axioms Rainbow.Substitution.successor

#check Rainbow.Ranks.paid
#print axioms Rainbow.Ranks.paid

#check Rainbow.Ranks.listed
#print axioms Rainbow.Ranks.listed

#check Rainbow.Ranks.overflow
#print axioms Rainbow.Ranks.overflow

#check Rainbow.Ranks.leftover
#print axioms Rainbow.Ranks.leftover

#check Rainbow.Ranks.anchor
#print axioms Rainbow.Ranks.anchor

#check Rainbow.ChainRate.chain_member
#print axioms Rainbow.ChainRate.chain_member

#check Rainbow.ChainRate.base_mem
#print axioms Rainbow.ChainRate.base_mem

#check Rainbow.ChainRate.base_info
#print axioms Rainbow.ChainRate.base_info

#check Rainbow.ChainRate.Petals.general
#print axioms Rainbow.ChainRate.Petals.general

#check Rainbow.ChainRate.Petals.place
#print axioms Rainbow.ChainRate.Petals.place

#check Rainbow.ChainRate.place_family
#print axioms Rainbow.ChainRate.place_family

#check Rainbow.ChainRate.contains_chain
#print axioms Rainbow.ChainRate.contains_chain

#check Rainbow.Layer.finish
#print axioms Rainbow.Layer.finish

#check Rainbow.square_bound
#print axioms Rainbow.square_bound

#check Rainbow.square
#print axioms Rainbow.square

#check Rainbow.cycle_bound
#print axioms Rainbow.cycle_bound

#check Rainbow.bound_mono
#print axioms Rainbow.bound_mono

#check Rainbow.protected_ring
#print axioms Rainbow.protected_ring

#check Rainbow.force
#print axioms Rainbow.force

#check Rainbow.ChainRate.Sizes.restrict
#print axioms Rainbow.ChainRate.Sizes.restrict

#check Rainbow.ChainRate.forcing
#print axioms Rainbow.ChainRate.forcing

#check Rainbow.Spectrum.orientation
#print axioms Rainbow.Spectrum.orientation

#check Rainbow.Spectrum.retained
#print axioms Rainbow.Spectrum.retained

#check Rainbow.Spectrum.forestCopy
#print axioms Rainbow.Spectrum.forestCopy

#check Rainbow.ChainRate.three_colours
#print axioms Rainbow.ChainRate.three_colours

#check Rainbow.ChainRate.rigid
#print axioms Rainbow.ChainRate.rigid

#check Rainbow.ChainRate.rim
#print axioms Rainbow.ChainRate.rim

#check Rainbow.ChainRate.close_fork
#print axioms Rainbow.ChainRate.close_fork

#check Rainbow.Substitution.Frame.bounded
#print axioms Rainbow.Substitution.Frame.bounded

#check Rainbow.Substitution.blockade
#print axioms Rainbow.Substitution.blockade

#check Rainbow.Substitution.evenCase
#print axioms Rainbow.Substitution.evenCase

#check Rainbow.Substitution.oddCase
#print axioms Rainbow.Substitution.oddCase

#check Rainbow.Substitution.exactOf
#print axioms Rainbow.Substitution.exactOf

#check Rainbow.Substitution.evenExact
#print axioms Rainbow.Substitution.evenExact

#check Rainbow.Substitution.classify
#print axioms Rainbow.Substitution.classify

#check Rainbow.Substitution.Exact.ratio
#print axioms Rainbow.Substitution.Exact.ratio

#check Rainbow.mentions_total
#print axioms Rainbow.mentions_total

#check Rainbow.rare
#print axioms Rainbow.rare

#check Rainbow.frequent_card
#print axioms Rainbow.frequent_card

#check Rainbow.light
#print axioms Rainbow.light

#check Rainbow.heavy_mass
#print axioms Rainbow.heavy_mass

#check Rainbow.row_sum_le
#print axioms Rainbow.row_sum_le

#check Rainbow.centres
#print axioms Rainbow.centres

#check Rainbow.ForestOver.bounds
#print axioms Rainbow.ForestOver.bounds

#check Rainbow.ForestOver.orient
#print axioms Rainbow.ForestOver.orient

#check Rainbow.fringe_layers
#print axioms Rainbow.fringe_layers

#check Rainbow.Ranks.allocate
#print axioms Rainbow.Ranks.allocate

#check Rainbow.Spectrum.line_sym
#print axioms Rainbow.Spectrum.line_sym

#check Rainbow.Spectrum.line_loop
#print axioms Rainbow.Spectrum.line_loop

#check Rainbow.Spectrum.line_tree
#print axioms Rainbow.Spectrum.line_tree

#check Rainbow.Spectrum.line_many
#print axioms Rainbow.Spectrum.line_many

#check Rainbow.Spectrum.line_few
#print axioms Rainbow.Spectrum.line_few

#check Rainbow.Spectrum.Profile.base_adj
#print axioms Rainbow.Spectrum.Profile.base_adj

#check Rainbow.Spectrum.Profile.inward
#print axioms Rainbow.Spectrum.Profile.inward

#check Rainbow.Spectrum.Profile.two
#print axioms Rainbow.Spectrum.Profile.two

#check Rainbow.Spectrum.Profile.connected
#print axioms Rainbow.Spectrum.Profile.connected

#check Rainbow.Spectrum.example_full
#print axioms Rainbow.Spectrum.example_full

#check Rainbow.Spectrum.example_bounded
#print axioms Rainbow.Spectrum.example_bounded

#check Rainbow.Graph.copy_iff
#print axioms Rainbow.Graph.copy_iff

#check Rainbow.Graph.universal_iff
#print axioms Rainbow.Graph.universal_iff

#check Rainbow.Graph.threshold
#print axioms Rainbow.Graph.threshold

#check Rainbow.Graph.edge_insert
#print axioms Rainbow.Graph.edge_insert

#check Rainbow.Graph.connected_sparse
#print axioms Rainbow.Graph.connected_sparse

#check Rainbow.Graph.dense_cycle
#print axioms Rainbow.Graph.dense_cycle

#check Rainbow.Graph.unicyclic_threshold
#print axioms Rainbow.Graph.unicyclic_threshold

#check Rainbow.mem_ends
#print axioms Rainbow.mem_ends

#check Rainbow.EndPath.close
#print axioms Rainbow.EndPath.close

#check Rainbow.end_step
#print axioms Rainbow.end_step

#check Rainbow.thin_bound
#print axioms Rainbow.thin_bound

#check Rainbow.guards
#print axioms Rainbow.guards

#check Rainbow.log_increment
#print axioms Rainbow.log_increment

#check Rainbow.harmonic
#print axioms Rainbow.harmonic

#check Rainbow.Petals.mentions_total
#print axioms Rainbow.Petals.mentions_total

#check Rainbow.Petals.rare
#print axioms Rainbow.Petals.rare

#check Rainbow.Petals.frequent_card
#print axioms Rainbow.Petals.frequent_card

#check Rainbow.Petals.rare_union
#print axioms Rainbow.Petals.rare_union

#check Rainbow.Cascade.front_le
#print axioms Rainbow.Cascade.front_le

#check Rainbow.Cascade.indexSet
#print axioms Rainbow.Cascade.indexSet

#check Rainbow.Cascade.Live.flip
#print axioms Rainbow.Cascade.Live.flip

#check Rainbow.Cascade.baseSize
#print axioms Rainbow.Cascade.baseSize

#check Rainbow.Cascade.centre
#print axioms Rainbow.Cascade.centre

#check Rainbow.Spectrum.Profile.member
#print axioms Rainbow.Spectrum.Profile.member

#check Rainbow.Spectrum.Profile.join
#print axioms Rainbow.Spectrum.Profile.join

#check Rainbow.Nested.root_mem
#print axioms Rainbow.Nested.root_mem

#check Rainbow.Nested.supply
#print axioms Rainbow.Nested.supply

#check Rainbow.Nested.barriers
#print axioms Rainbow.Nested.barriers

#check Rainbow.Long.front
#print axioms Rainbow.Long.front

#check Rainbow.Long.label
#print axioms Rainbow.Long.label

#check Rainbow.Long.copy
#print axioms Rainbow.Long.copy

#check Rainbow.Ranks.vector
#print axioms Rainbow.Ranks.vector

#check Rainbow.Ranks.transfer
#print axioms Rainbow.Ranks.transfer

#check Rainbow.Ranks.chain
#print axioms Rainbow.Ranks.chain

#check Rainbow.Ranks.paired_order
#print axioms Rainbow.Ranks.paired_order

#check Rainbow.Ranks.curve
#print axioms Rainbow.Ranks.curve

#check Rainbow.Ranks.Start.eq
#print axioms Rainbow.Ranks.Start.eq

#check Rainbow.Ranks.Law.bounds
#print axioms Rainbow.Ranks.Law.bounds

#check Rainbow.Ranks.powers
#print axioms Rainbow.Ranks.powers

#check Rainbow.Ranks.Law.ratio
#print axioms Rainbow.Ranks.Law.ratio

#check Rainbow.Ranks.exact_g
#print axioms Rainbow.Ranks.exact_g

#check Rainbow.Ranks.spectrum
#print axioms Rainbow.Ranks.spectrum

#check Rainbow.Spectrum.survives
#print axioms Rainbow.Spectrum.survives

#check Rainbow.Spectrum.Profile.odd_conflict
#print axioms Rainbow.Spectrum.Profile.odd_conflict

#check Rainbow.Spectrum.Profile.even_upper
#print axioms Rainbow.Spectrum.Profile.even_upper

#check Rainbow.Spectrum.Profile.even_lower
#print axioms Rainbow.Spectrum.Profile.even_lower

#check Rainbow.Spectrum.Profile.forest
#print axioms Rainbow.Spectrum.Profile.forest

#check Rainbow.Spectrum.Profile.even
#print axioms Rainbow.Spectrum.Profile.even

#check Rainbow.Spectrum.Profile.chooseRoots
#print axioms Rainbow.Spectrum.Profile.chooseRoots

#check Rainbow.Spectrum.Profile.odd
#print axioms Rainbow.Spectrum.Profile.odd

#check Rainbow.Spectrum.Profile.trichotomy
#print axioms Rainbow.Spectrum.Profile.trichotomy

#check Rainbow.Cascade.addPoint
#print axioms Rainbow.Cascade.addPoint

#check Rainbow.Cascade.build
#print axioms Rainbow.Cascade.build

#check Rainbow.Cascade.rows
#print axioms Rainbow.Cascade.rows

#check Rainbow.Cascade.batch
#print axioms Rainbow.Cascade.batch

#check Rainbow.Cascade.openBank
#print axioms Rainbow.Cascade.openBank

#check Rainbow.PruneRank.Persistent.core
#print axioms Rainbow.PruneRank.Persistent.core

#check Rainbow.PruneRank.left_mark
#print axioms Rainbow.PruneRank.left_mark

#check Rainbow.PruneRank.no_hub_core
#print axioms Rainbow.PruneRank.no_hub_core

#check Rainbow.PruneRank.stripe_realization
#print axioms Rainbow.PruneRank.stripe_realization

#check Rainbow.PruneRank.HubCore.bound
#print axioms Rainbow.PruneRank.HubCore.bound

#check Rainbow.PruneRank.HubCore.linear
#print axioms Rainbow.PruneRank.HubCore.linear

#check Rainbow.PruneRank.infinite_rank_linear
#print axioms Rainbow.PruneRank.infinite_rank_linear

#check Rainbow.PruneRank.HubCore.subpower
#print axioms Rainbow.PruneRank.HubCore.subpower

#check Rainbow.PruneRank.testCore_iff
#print axioms Rainbow.PruneRank.testCore_iff

#check Rainbow.PruneRank.hub_triangle
#print axioms Rainbow.PruneRank.hub_triangle

#check Rainbow.PruneRank.nine
#print axioms Rainbow.PruneRank.nine

#check Rainbow.PruneRank.Garland.loop
#print axioms Rainbow.PruneRank.Garland.loop

#check Rainbow.PruneRank.Garland.sym
#print axioms Rainbow.PruneRank.Garland.sym

#check Rainbow.PruneRank.Garland.hub_iff
#print axioms Rainbow.PruneRank.Garland.hub_iff

#check Rainbow.PruneRank.Garland.no_edges
#print axioms Rainbow.PruneRank.Garland.no_edges

#check Rainbow.PruneRank.Garland.core
#print axioms Rainbow.PruneRank.Garland.core

#check Rainbow.PruneRank.Garland.cycles
#print axioms Rainbow.PruneRank.Garland.cycles

#check Rainbow.Graph.copy_of_degrees
#print axioms Rainbow.Graph.copy_of_degrees

#check Rainbow.Graph.linear_lower
#print axioms Rainbow.Graph.linear_lower

#check Rainbow.sparse_lists
#print axioms Rainbow.sparse_lists

#check Rainbow.Layer.load_flip
#print axioms Rainbow.Layer.load_flip

#check Rainbow.Layer.charge_flip
#print axioms Rainbow.Layer.charge_flip

#check Rainbow.Layer.Links.dest
#print axioms Rainbow.Layer.Links.dest

#check Rainbow.Layer.Links.size
#print axioms Rainbow.Layer.Links.size

#check Rainbow.Layer.Links.total
#print axioms Rainbow.Layer.Links.total

#check Rainbow.Layer.Links.cap
#print axioms Rainbow.Layer.Links.cap

#check Rainbow.Layer.Links.floor_bound
#print axioms Rainbow.Layer.Links.floor_bound

#check Rainbow.Layer.Links.cap_all
#print axioms Rainbow.Layer.Links.cap_all

#check Rainbow.Layer.local_square
#print axioms Rainbow.Layer.local_square

#check Rainbow.Spectrum.deep_step
#print axioms Rainbow.Spectrum.deep_step

#check Rainbow.Spectrum.Deep.hub
#print axioms Rainbow.Spectrum.Deep.hub

#check Rainbow.Spectrum.mem_deep
#print axioms Rainbow.Spectrum.mem_deep

#check Rainbow.Spectrum.slots
#print axioms Rainbow.Spectrum.slots

#check Rainbow.Spectrum.squareRealization
#print axioms Rainbow.Spectrum.squareRealization

#check Rainbow.Spectrum.Square.lock
#print axioms Rainbow.Spectrum.Square.lock

#check Rainbow.Spectrum.Square.sparse
#print axioms Rainbow.Spectrum.Square.sparse

#check Rainbow.Spectrum.upper
#print axioms Rainbow.Spectrum.upper

#check Rainbow.Nested.flip
#print axioms Rainbow.Nested.flip

#check Rainbow.Nested.esym
#print axioms Rainbow.Nested.esym

#check Rainbow.Nested.keep
#print axioms Rainbow.Nested.keep

#check Rainbow.Nested.stepMark
#print axioms Rainbow.Nested.stepMark

#check Rainbow.Nested.mass_step
#print axioms Rainbow.Nested.mass_step

#check Rainbow.Ranks.restrict_gate
#print axioms Rainbow.Ranks.restrict_gate

#check Rainbow.Ranks.blockCost
#print axioms Rainbow.Ranks.blockCost

#check Rainbow.Ranks.bounded
#print axioms Rainbow.Ranks.bounded

#check Rainbow.Layer.reduced
#print axioms Rainbow.Layer.reduced

#check Rainbow.Layer.lists_mass
#print axioms Rainbow.Layer.lists_mass

#check Rainbow.Layer.slice_card
#print axioms Rainbow.Layer.slice_card

#check Rainbow.Substitution.insertOne
#print axioms Rainbow.Substitution.insertOne

#check Rainbow.Substitution.mixed
#print axioms Rainbow.Substitution.mixed

#check Rainbow.Substitution.assemble
#print axioms Rainbow.Substitution.assemble

#check Rainbow.ModuleColor.parts
#print axioms Rainbow.ModuleColor.parts

#check Rainbow.module_realize
#print axioms Rainbow.module_realize

#check Rainbow.Layer.visible_sub
#print axioms Rainbow.Layer.visible_sub

#check Rainbow.Layer.observer_bound
#print axioms Rainbow.Layer.observer_bound

#check Rainbow.Nested.charge
#print axioms Rainbow.Nested.charge

#check Rainbow.Nested.Walls.eq
#print axioms Rainbow.Nested.Walls.eq

#check Rainbow.Nested.byRow
#print axioms Rainbow.Nested.byRow

#check Rainbow.Nested.Few.weaken
#print axioms Rainbow.Nested.Few.weaken

#check Rainbow.Ranks.Store.next
#print axioms Rainbow.Ranks.Store.next

#check Rainbow.Ranks.extend_disjoint
#print axioms Rainbow.Ranks.extend_disjoint

#check Rainbow.Ranks.Store.packClear
#print axioms Rainbow.Ranks.Store.packClear

#check Rainbow.Ranks.suffix_run
#print axioms Rainbow.Ranks.suffix_run

#check Rainbow.Spectrum.pack
#print axioms Rainbow.Spectrum.pack

#check Rainbow.Spectrum.lab
#print axioms Rainbow.Spectrum.lab

#check Rainbow.ChainRate.extend_packets
#print axioms Rainbow.ChainRate.extend_packets

#check Rainbow.ChainRate.plan
#print axioms Rainbow.ChainRate.plan

#check Rainbow.Nested.initial
#print axioms Rainbow.Nested.initial

#check Rainbow.Nested.paint
#print axioms Rainbow.Nested.paint

#check Rainbow.Ranks.singletonMap
#print axioms Rainbow.Ranks.singletonMap

#check Rainbow.Ranks.paired
#print axioms Rainbow.Ranks.paired

#check Rainbow.ChainRate.parameters
#print axioms Rainbow.ChainRate.parameters

#check Rainbow.Nested.bill_next
#print axioms Rainbow.Nested.bill_next

#check Rainbow.Nested.units
#print axioms Rainbow.Nested.units

#check Rainbow.Nested.addRows
#print axioms Rainbow.Nested.addRows

#check Rainbow.Nested.stack
#print axioms Rainbow.Nested.stack

#check Rainbow.Nested.core
#print axioms Rainbow.Nested.core

#check Rainbow.Nested.safe
#print axioms Rainbow.Nested.safe

#check Rainbow.low
#print axioms Rainbow.low

#check Rainbow.core_loss
#print axioms Rainbow.core_loss

#check Rainbow.peel
#print axioms Rainbow.peel

#check Rainbow.PruneRank.step
#print axioms Rainbow.PruneRank.step

#check Rainbow.PruneRank.Peels.earlier
#print axioms Rainbow.PruneRank.Peels.earlier

#check Rainbow.PruneRank.Peels.start
#print axioms Rainbow.PruneRank.Peels.start

#check Rainbow.PruneRank.Peels.edge
#print axioms Rainbow.PruneRank.Peels.edge

#check Rainbow.PruneRank.Unique.later
#print axioms Rainbow.PruneRank.Unique.later

#check Rainbow.PruneRank.Triangle.lift
#print axioms Rainbow.PruneRank.Triangle.lift

#check Rainbow.PruneRank.Hub.lift
#print axioms Rainbow.PruneRank.Hub.lift

#check Rainbow.PruneRank.Peels.lift
#print axioms Rainbow.PruneRank.Peels.lift

#check Rainbow.PruneRank.Persistent.many
#print axioms Rainbow.PruneRank.Persistent.many

#check Rainbow.PruneRank.persistent_iff
#print axioms Rainbow.PruneRank.persistent_iff

#check Rainbow.PruneRank.persistent_all
#print axioms Rainbow.PruneRank.persistent_all

#check Rainbow.PruneRank.Compute.hub_iff
#print axioms Rainbow.PruneRank.Compute.hub_iff

#check Rainbow.PruneRank.Compute.initial_iff
#print axioms Rainbow.PruneRank.Compute.initial_iff

#check Rainbow.PruneRank.Compute.scan_iff
#print axioms Rainbow.PruneRank.Compute.scan_iff

#check Rainbow.PruneRank.Compute.check_iff
#print axioms Rainbow.PruneRank.Compute.check_iff

#check Rainbow.ChainRate.no_three
#print axioms Rainbow.ChainRate.no_three

#check Rainbow.ChainRate.cheap_end
#print axioms Rainbow.ChainRate.cheap_end

#check Rainbow.ChainRate.peel_ends
#print axioms Rainbow.ChainRate.peel_ends

#check Rainbow.Substitution.twins
#print axioms Rainbow.Substitution.twins

#check Rainbow.Substitution.full
#print axioms Rainbow.Substitution.full

#check Rainbow.Substitution.pathFrame
#print axioms Rainbow.Substitution.pathFrame

#check Rainbow.Substitution.pathLaw
#print axioms Rainbow.Substitution.pathLaw

#check Rainbow.Substitution.leftArm
#print axioms Rainbow.Substitution.leftArm

#check Rainbow.Substitution.atRoot
#print axioms Rainbow.Substitution.atRoot

#check Rainbow.Substitution.rightArm
#print axioms Rainbow.Substitution.rightArm

#check Rainbow.Substitution.portCoord
#print axioms Rainbow.Substitution.portCoord

#check Rainbow.Substitution.intersections
#print axioms Rainbow.Substitution.intersections

#check Rainbow.Substitution.lengths
#print axioms Rainbow.Substitution.lengths

#check Rainbow.Substitution.chainIn
#print axioms Rainbow.Substitution.chainIn

#check Rainbow.Substitution.armBack
#print axioms Rainbow.Substitution.armBack

#check Rainbow.Layer.prune
#print axioms Rainbow.Layer.prune

#check Rainbow.Ranks.cap_room
#print axioms Rainbow.Ranks.cap_room

#check Rainbow.Ranks.charge_room
#print axioms Rainbow.Ranks.charge_room

#check Rainbow.Ranks.retained_stock
#print axioms Rainbow.Ranks.retained_stock

#check Rainbow.Ranks.stock_vector
#print axioms Rainbow.Ranks.stock_vector

#check Rainbow.ChainRate.distribute_two
#print axioms Rainbow.ChainRate.distribute_two

#check Rainbow.radial_bound
#print axioms Rainbow.radial_bound

#check Rainbow.Layer.leaves_le
#print axioms Rainbow.Layer.leaves_le

#check Rainbow.Layer.height_le
#print axioms Rainbow.Layer.height_le

#check Rainbow.Layer.height_attained
#print axioms Rainbow.Layer.height_attained

#check Rainbow.Layer.low_card
#print axioms Rainbow.Layer.low_card

#check Rainbow.Realization.glue_sym
#print axioms Rainbow.Realization.glue_sym

#check Rainbow.Realization.glue_mass
#print axioms Rainbow.Realization.glue_mass

#check Rainbow.Realization.glue_cycle
#print axioms Rainbow.Realization.glue_cycle

#check Rainbow.Realization.on_set
#print axioms Rainbow.Realization.on_set

#check Rainbow.realize
#print axioms Rainbow.realize

#check Rainbow.Cascade.universal
#print axioms Rainbow.Cascade.universal

#check Rainbow.Cascade.upper
#print axioms Rainbow.Cascade.upper

#check Rainbow.Cascade.vanishing
#print axioms Rainbow.Cascade.vanishing

#check Rainbow.Cascade.eight
#print axioms Rainbow.Cascade.eight

#check Rainbow.Cascade.ten
#print axioms Rainbow.Cascade.ten

#check Rainbow.Long.register
#print axioms Rainbow.Long.register

#check Rainbow.Long.Cheap.rest
#print axioms Rainbow.Long.Cheap.rest

#check Rainbow.Long.thin
#print axioms Rainbow.Long.thin

#check Rainbow.Long.Gate.eq
#print axioms Rainbow.Long.Gate.eq

#check Rainbow.Ranks.width_pos
#print axioms Rainbow.Ranks.width_pos

#check Rainbow.Ranks.width_floor
#print axioms Rainbow.Ranks.width_floor

#check Rainbow.Ranks.fan
#print axioms Rainbow.Ranks.fan

#check Rainbow.Ranks.firm
#print axioms Rainbow.Ranks.firm

#check Rainbow.Ranks.bottleneck
#print axioms Rainbow.Ranks.bottleneck

#check Rainbow.Ranks.limited
#print axioms Rainbow.Ranks.limited

#check Rainbow.Cuts.packets_commute
#print axioms Rainbow.Cuts.packets_commute

#check Rainbow.Cuts.with_ready
#print axioms Rainbow.Cuts.with_ready

#check Rainbow.Cuts.packet_progress
#print axioms Rainbow.Cuts.packet_progress

#check Rainbow.Cuts.grow_packets
#print axioms Rainbow.Cuts.grow_packets

#check Rainbow.Cuts.trim_packets
#print axioms Rainbow.Cuts.trim_packets

#check Rainbow.Cuts.reserve_packets
#print axioms Rainbow.Cuts.reserve_packets

#check Rainbow.ChainRate.simultaneous
#print axioms Rainbow.ChainRate.simultaneous

#check Rainbow.ChainRate.restrict_copy
#print axioms Rainbow.ChainRate.restrict_copy

#check Rainbow.ChainRate.least_upper
#print axioms Rainbow.ChainRate.least_upper

#check Rainbow.ChainRate.obstruction
#print axioms Rainbow.ChainRate.obstruction

#check Rainbow.ChainRate.family_order
#print axioms Rainbow.ChainRate.family_order

#check Rainbow.ChainRate.chain_order
#print axioms Rainbow.ChainRate.chain_order

#check Rainbow.deep_sub
#print axioms Rainbow.deep_sub

#check Rainbow.deep_loss
#print axioms Rainbow.deep_loss

#check Rainbow.step_out
#print axioms Rainbow.step_out

#check Rainbow.return_path
#print axioms Rainbow.return_path

#check Rainbow.seed
#print axioms Rainbow.seed

#check Rainbow.return_forced
#print axioms Rainbow.return_forced

#check Rainbow.square_low
#print axioms Rainbow.square_low

#check Rainbow.block_lists
#print axioms Rainbow.block_lists

#check Rainbow.no_roots
#print axioms Rainbow.no_roots

#check Rainbow.supply_mono
#print axioms Rainbow.supply_mono

#check Rainbow.logCard_mono
#print axioms Rainbow.logCard_mono

#check Rainbow.mem_abundant
#print axioms Rainbow.mem_abundant

#check Rainbow.rotate_root
#print axioms Rainbow.rotate_root

#check Rainbow.Ranks.baseRoot_pow
#print axioms Rainbow.Ranks.baseRoot_pow

#check Rainbow.Ranks.baseRoot_order
#print axioms Rainbow.Ranks.baseRoot_order

#check Rainbow.Ranks.round_order
#print axioms Rainbow.Ranks.round_order

#check Rainbow.Ranks.stocks
#print axioms Rainbow.Ranks.stocks

#check Rainbow.Ranks.EvenScale.baseRoot_pow
#print axioms Rainbow.Ranks.EvenScale.baseRoot_pow

#check Rainbow.Ranks.EvenScale.baseRoot_order
#print axioms Rainbow.Ranks.EvenScale.baseRoot_order

#check Rainbow.Ranks.EvenScale.round_order
#print axioms Rainbow.Ranks.EvenScale.round_order

#check Rainbow.Ranks.EvenScale.stocks
#print axioms Rainbow.Ranks.EvenScale.stocks

#check Rainbow.Layer.Links.band_row
#print axioms Rainbow.Layer.Links.band_row

#check Rainbow.Long.Run.ends
#print axioms Rainbow.Long.Run.ends

#check Rainbow.Long.Run.count
#print axioms Rainbow.Long.Run.count

#check Rainbow.Long.single
#print axioms Rainbow.Long.single

#check Rainbow.Long.Run.join
#print axioms Rainbow.Long.Run.join

#check Rainbow.Long.Run.reverse
#print axioms Rainbow.Long.Run.reverse

#check Rainbow.Long.Clear.reverse
#print axioms Rainbow.Long.Clear.reverse

#check Rainbow.Long.Clear.join
#print axioms Rainbow.Long.Clear.join

#check Rainbow.Long.clearOne
#print axioms Rainbow.Long.clearOne

#check Rainbow.Long.Port.reverse
#print axioms Rainbow.Long.Port.reverse

#check Rainbow.Ranks.Cheap.rest
#print axioms Rainbow.Ranks.Cheap.rest

#check Rainbow.Ranks.thin
#print axioms Rainbow.Ranks.thin

#check Rainbow.ChainRate.regular
#print axioms Rainbow.ChainRate.regular

#check Rainbow.ChainRate.Regular.cube
#print axioms Rainbow.ChainRate.Regular.cube

#check Rainbow.ChainRate.Regular.log_bound
#print axioms Rainbow.ChainRate.Regular.log_bound

#check Rainbow.ChainRate.formula
#print axioms Rainbow.ChainRate.formula

#check Rainbow.ChainRate.Regular.one
#print axioms Rainbow.ChainRate.Regular.one

#check Rainbow.Ranks.EvenScale.square
#print axioms Rainbow.Ranks.EvenScale.square

#check Rainbow.Ranks.scan
#print axioms Rainbow.Ranks.scan

#check Rainbow.Nested.outside
#print axioms Rainbow.Nested.outside

#check Rainbow.Nested.schedule
#print axioms Rainbow.Nested.schedule

#check Rainbow.Layer.screen
#print axioms Rainbow.Layer.screen

#check Rainbow.ChainRate.certificate
#print axioms Rainbow.ChainRate.certificate

#check Rainbow.ChainRate.seed_placed
#print axioms Rainbow.ChainRate.seed_placed

#check Rainbow.ChainRate.between
#print axioms Rainbow.ChainRate.between

#check Rainbow.ChainRate.chain_between
#print axioms Rainbow.ChainRate.chain_between

#check Rainbow.ChainRate.loose_contains
#print axioms Rainbow.ChainRate.loose_contains

#check Rainbow.ChainRate.longer
#print axioms Rainbow.ChainRate.longer

#check Rainbow.Substitution.oddPath
#print axioms Rainbow.Substitution.oddPath

#check Rainbow.Substitution.evenPath
#print axioms Rainbow.Substitution.evenPath

#check Rainbow.Substitution.subdivide
#print axioms Rainbow.Substitution.subdivide

#check Rainbow.Substitution.interpolate
#print axioms Rainbow.Substitution.interpolate

#check Rainbow.Substitution.smallExample
#print axioms Rainbow.Substitution.smallExample

#check Rainbow.Substitution.moveRoot
#print axioms Rainbow.Substitution.moveRoot

#check Rainbow.Substitution.noFiniteTags
#print axioms Rainbow.Substitution.noFiniteTags

#check Rainbow.Long.safe6
#print axioms Rainbow.Long.safe6

#check Rainbow.Long.outside6
#print axioms Rainbow.Long.outside6

#check Rainbow.Long.schedule6
#print axioms Rainbow.Long.schedule6

#check Rainbow.Substitution.bracket
#print axioms Rainbow.Substitution.bracket

#check Rainbow.Substitution.integralRates
#print axioms Rainbow.Substitution.integralRates

#check Rainbow.Substitution.factorPos
#print axioms Rainbow.Substitution.factorPos

#check Rainbow.Substitution.sharp
#print axioms Rainbow.Substitution.sharp

#check Rainbow.witness
#print axioms Rainbow.witness

#check Rainbow.square_witness
#print axioms Rainbow.square_witness

#check Rainbow.simultaneous
#print axioms Rainbow.simultaneous

#check Rainbow.mem_fault
#print axioms Rainbow.mem_fault

#check Rainbow.listed_spokes
#print axioms Rainbow.listed_spokes

#check Rainbow.listed_row
#print axioms Rainbow.listed_row

#check Rainbow.Graph.copy_split_one
#print axioms Rainbow.Graph.copy_split_one

#check Rainbow.Spectrum.chooseSquareWidths
#print axioms Rainbow.Spectrum.chooseSquareWidths

#check Rainbow.Spectrum.squareCost
#print axioms Rainbow.Spectrum.squareCost

#check Rainbow.Spectrum.squarePlan
#print axioms Rainbow.Spectrum.squarePlan

#check Rainbow.Sparse.used
#print axioms Rainbow.Sparse.used

#check Rainbow.Sparse.room
#print axioms Rainbow.Sparse.room

#check Rainbow.fresh
#print axioms Rainbow.fresh

#check Rainbow.next_trail
#print axioms Rainbow.next_trail

#check Rainbow.Sparse.path
#print axioms Rainbow.Sparse.path

#check Rainbow.collision
#print axioms Rainbow.collision

#check Rainbow.Sparse.cycle
#print axioms Rainbow.Sparse.cycle

#check Rainbow.big_star
#print axioms Rainbow.big_star

#check Rainbow.Substitution.privateSide
#print axioms Rainbow.Substitution.privateSide

#check Rainbow.Substitution.privateHub
#print axioms Rainbow.Substitution.privateHub

#check Rainbow.Substitution.privateDepth
#print axioms Rainbow.Substitution.privateDepth

#check Rainbow.Substitution.owner
#print axioms Rainbow.Substitution.owner

#check Rainbow.Substitution.noBaseTriangle
#print axioms Rainbow.Substitution.noBaseTriangle

#check Rainbow.Substitution.terminalOnly
#print axioms Rainbow.Substitution.terminalOnly

#check Rainbow.Substitution.strict
#print axioms Rainbow.Substitution.strict

#check Rainbow.Rectangle.mem_live
#print axioms Rainbow.Rectangle.mem_live

#check Rainbow.Rectangle.total_live
#print axioms Rainbow.Rectangle.total_live

#check Rainbow.Unequal.debit
#print axioms Rainbow.Unequal.debit

#check Rainbow.Unequal.assign
#print axioms Rainbow.Unequal.assign

#check Rainbow.Book.paint_sym
#print axioms Rainbow.Book.paint_sym

#check Rainbow.Book.mass_eq
#print axioms Rainbow.Book.mass_eq

#check Rainbow.Book.twice_forward
#print axioms Rainbow.Book.twice_forward

#check Rainbow.Book.internal
#print axioms Rainbow.Book.internal

#check Rainbow.Book.total_price
#print axioms Rainbow.Book.total_price

#check Rainbow.Book.star_price
#print axioms Rainbow.Book.star_price

#check Rainbow.Book.pay
#print axioms Rainbow.Book.pay

#check Rainbow.Book.paint_mass
#print axioms Rainbow.Book.paint_mass

#check Rainbow.Unequal.transport
#print axioms Rainbow.Unequal.transport

#check Rainbow.Stripe66.allocate
#print axioms Rainbow.Stripe66.allocate

#check Rainbow.Ranks.arrive
#print axioms Rainbow.Ranks.arrive

#check Rainbow.Ranks.closeEnds
#print axioms Rainbow.Ranks.closeEnds

#check Rainbow.Ranks.connect
#print axioms Rainbow.Ranks.connect

#check Rainbow.Ranks.mult_pos
#print axioms Rainbow.Ranks.mult_pos

#check Rainbow.Ranks.arms
#print axioms Rainbow.Ranks.arms

#check Rainbow.Ranks.odd
#print axioms Rainbow.Ranks.odd

#check Rainbow.Long.units
#print axioms Rainbow.Long.units

#check Rainbow.Long.add6
#print axioms Rainbow.Long.add6

#check Rainbow.Long.stack6
#print axioms Rainbow.Long.stack6

#check Rainbow.Long.start6
#print axioms Rainbow.Long.start6

#check Rainbow.Substitution.tail_mass
#print axioms Rainbow.Substitution.tail_mass

#check Rainbow.Substitution.population
#print axioms Rainbow.Substitution.population

#check Rainbow.Substitution.tailRoot
#print axioms Rainbow.Substitution.tailRoot

#check Rainbow.Substitution.simultaneous
#print axioms Rainbow.Substitution.simultaneous

#check Rainbow.Substitution.supplyVector
#print axioms Rainbow.Substitution.supplyVector

#check Rainbow.Spectrum.Profile.base_in
#print axioms Rainbow.Spectrum.Profile.base_in

#check Rainbow.Spectrum.Profile.arm_in
#print axioms Rainbow.Spectrum.Profile.arm_in

#check Rainbow.Spectrum.Profile.edge_base
#print axioms Rainbow.Spectrum.Profile.edge_base

#check Rainbow.Spectrum.Profile.edge_arm
#print axioms Rainbow.Spectrum.Profile.edge_arm

#check Rainbow.Spectrum.Profile.second
#print axioms Rainbow.Spectrum.Profile.second

#check Rainbow.Spectrum.Profile.loop
#print axioms Rainbow.Spectrum.Profile.loop

#check Rainbow.Spectrum.Profile.symm
#print axioms Rainbow.Spectrum.Profile.symm

#check Rainbow.Spectrum.Profile.armTriangle
#print axioms Rainbow.Spectrum.Profile.armTriangle

#check Rainbow.Spectrum.Profile.firstTriangle
#print axioms Rainbow.Spectrum.Profile.firstTriangle

#check Rainbow.Spectrum.Profile.Twin.hub
#print axioms Rainbow.Spectrum.Profile.Twin.hub

#check Rainbow.Spectrum.Profile.Twin.survive
#print axioms Rainbow.Spectrum.Profile.Twin.survive

#check Rainbow.Spectrum.Profile.deep_conflict
#print axioms Rainbow.Spectrum.Profile.deep_conflict

#check Rainbow.Spectrum.Profile.cyclic
#print axioms Rainbow.Spectrum.Profile.cyclic

#check Rainbow.Cascade.targets
#print axioms Rainbow.Cascade.targets

#check Rainbow.Ranks.reduceBudget
#print axioms Rainbow.Ranks.reduceBudget

#check Rainbow.Ranks.extra
#print axioms Rainbow.Ranks.extra

#check Rainbow.Ranks.plentiful
#print axioms Rainbow.Ranks.plentiful

#check Rainbow.Ranks.arrange
#print axioms Rainbow.Ranks.arrange

#check Rainbow.Ranks.stages
#print axioms Rainbow.Ranks.stages

#check Rainbow.Graph.chain_sym
#print axioms Rainbow.Graph.chain_sym

#check Rainbow.Graph.chain_loop
#print axioms Rainbow.Graph.chain_loop

#check Rainbow.Graph.chain_cactus
#print axioms Rainbow.Graph.chain_cactus

#check Rainbow.Graph.chain_free
#print axioms Rainbow.Graph.chain_free

#check Rainbow.RingIn.copy
#print axioms Rainbow.RingIn.copy

#check Rainbow.family_budget
#print axioms Rainbow.family_budget

#check Rainbow.pseudoforest_divisor
#print axioms Rainbow.pseudoforest_divisor

#check Rainbow.pseudoforest_lower
#print axioms Rainbow.pseudoforest_lower

#check Rainbow.square_lower
#print axioms Rainbow.square_lower

#check Rainbow.cyclic_upper
#print axioms Rainbow.cyclic_upper

#check Rainbow.pseudoforest_threshold
#print axioms Rainbow.pseudoforest_threshold

#check Rainbow.cycle_threshold
#print axioms Rainbow.cycle_threshold

#check Rainbow.square_threshold
#print axioms Rainbow.square_threshold

#check Rainbow.mem_vert
#print axioms Rainbow.mem_vert

#check Rainbow.mem_link
#print axioms Rainbow.mem_link

#check Rainbow.verts_le
#print axioms Rainbow.verts_le

#check Rainbow.links_le
#print axioms Rainbow.links_le

#check Rainbow.Trail.start
#print axioms Rainbow.Trail.start

#check Rainbow.snoc_old
#print axioms Rainbow.snoc_old

#check Rainbow.snoc_last
#print axioms Rainbow.snoc_last

#check Rainbow.add_inj
#print axioms Rainbow.add_inj

#check Rainbow.Trail.diff_snoc
#print axioms Rainbow.Trail.diff_snoc

#check Rainbow.Trail.step
#print axioms Rainbow.Trail.step

#check Rainbow.Trail.close
#print axioms Rainbow.Trail.close

#check Rainbow.verts_snoc
#print axioms Rainbow.verts_snoc

#check Rainbow.links_snoc
#print axioms Rainbow.links_snoc

#check Rainbow.Trail.clean
#print axioms Rainbow.Trail.clean

#check Rainbow.RingIn.mono
#print axioms Rainbow.RingIn.mono

#check Rainbow.Cascade.Live.charge
#print axioms Rainbow.Cascade.Live.charge

#check Rainbow.Cascade.Live.locked
#print axioms Rainbow.Cascade.Live.locked

#check Rainbow.Cascade.forbidden
#print axioms Rainbow.Cascade.forbidden

#check Rainbow.ChainRate.account
#print axioms Rainbow.ChainRate.account

#check Rainbow.ChainRate.force_fork
#print axioms Rainbow.ChainRate.force_fork

#check Rainbow.Cuts.parameters
#print axioms Rainbow.Cuts.parameters

#check Rainbow.upper
#print axioms Rainbow.upper

#check Rainbow.PruneRank.Colours.blade
#print axioms Rainbow.PruneRank.Colours.blade

#check Rainbow.PruneRank.Colours.clash
#print axioms Rainbow.PruneRank.Colours.clash

#check Rainbow.PruneRank.Packed.lock
#print axioms Rainbow.PruneRank.Packed.lock

#check Rainbow.PruneRank.Packed.central
#print axioms Rainbow.PruneRank.Packed.central

#check Rainbow.PruneRank.Packed.unique
#print axioms Rainbow.PruneRank.Packed.unique

#check Rainbow.PruneRank.realize
#print axioms Rainbow.PruneRank.realize

#check Rainbow.PruneRank.upper_if
#print axioms Rainbow.PruneRank.upper_if

#check Rainbow.PruneRank.upper_of
#print axioms Rainbow.PruneRank.upper_of

#check Rainbow.PruneRank.upper
#print axioms Rainbow.PruneRank.upper

#check Rainbow.Cuts.refund
#print axioms Rainbow.Cuts.refund

#check Rainbow.Cuts.spent
#print axioms Rainbow.Cuts.spent

#check Rainbow.Cuts.afford
#print axioms Rainbow.Cuts.afford

#check Rainbow.Cuts.splitCut
#print axioms Rainbow.Cuts.splitCut

#check Rainbow.Cuts.star
#print axioms Rainbow.Cuts.star

#check Rainbow.Cuts.pull
#print axioms Rainbow.Cuts.pull

#check Rainbow.Cuts.pullMany
#print axioms Rainbow.Cuts.pullMany

#check Rainbow.Cuts.base
#print axioms Rainbow.Cuts.base

#check Rainbow.Cuts.emptyReady
#print axioms Rainbow.Cuts.emptyReady

#check Rainbow.Cuts.manyZero
#print axioms Rainbow.Cuts.manyZero

#check Rainbow.Cuts.manyOne
#print axioms Rainbow.Cuts.manyOne

#check Rainbow.Cuts.stepEdges
#print axioms Rainbow.Cuts.stepEdges

#check Rainbow.Cuts.twice
#print axioms Rainbow.Cuts.twice

#check Rainbow.Cuts.cross
#print axioms Rainbow.Cuts.cross

#check Rainbow.Cuts.least
#print axioms Rainbow.Cuts.least

#check Rainbow.Cuts.clusters
#print axioms Rainbow.Cuts.clusters

#check Rainbow.Cuts.stars
#print axioms Rainbow.Cuts.stars

#check Rainbow.Cuts.grow
#print axioms Rainbow.Cuts.grow

#check Rainbow.Cuts.mass_le
#print axioms Rainbow.Cuts.mass_le

#check Rainbow.Cuts.total_le
#print axioms Rainbow.Cuts.total_le

#check Rainbow.Cuts.mass_spend
#print axioms Rainbow.Cuts.mass_spend

#check Rainbow.Cuts.stillLarge
#print axioms Rainbow.Cuts.stillLarge

#check Rainbow.Cuts.trim
#print axioms Rainbow.Cuts.trim

#check Rainbow.Cuts.reserve
#print axioms Rainbow.Cuts.reserve

#check Rainbow.Cuts.exactOrder
#print axioms Rainbow.Cuts.exactOrder

#check Rainbow.Cuts.extend
#print axioms Rainbow.Cuts.extend

#check Rainbow.Cuts.save
#print axioms Rainbow.Cuts.save

#check Rainbow.Cuts.progress
#print axioms Rainbow.Cuts.progress

#check Rainbow.Cuts.splitSize
#print axioms Rainbow.Cuts.splitSize

#check Rainbow.Ranks.EvenScale.cap_room
#print axioms Rainbow.Ranks.EvenScale.cap_room

#check Rainbow.Ranks.EvenScale.charge_room
#print axioms Rainbow.Ranks.EvenScale.charge_room

#check Rainbow.Ranks.EvenScale.retained_stock
#print axioms Rainbow.Ranks.EvenScale.retained_stock

#check Rainbow.Ranks.EvenScale.stock_vector
#print axioms Rainbow.Ranks.EvenScale.stock_vector

#check Rainbow.Ranks.begins
#print axioms Rainbow.Ranks.begins

#check Rainbow.Ranks.supplied
#print axioms Rainbow.Ranks.supplied

#check Rainbow.Ranks.records
#print axioms Rainbow.Ranks.records

#check Rainbow.Ranks.descend
#print axioms Rainbow.Ranks.descend

#check Rainbow.ChainRate.width
#print axioms Rainbow.ChainRate.width

#check Rainbow.Cascade.chooseWidths
#print axioms Rainbow.Cascade.chooseWidths

#check Rainbow.Cascade.payLock
#print axioms Rainbow.Cascade.payLock

#check Rainbow.Cascade.allocate
#print axioms Rainbow.Cascade.allocate

#check Rainbow.Substitution.steps
#print axioms Rainbow.Substitution.steps

#check Rainbow.Substitution.schedule
#print axioms Rainbow.Substitution.schedule

#check Rainbow.Blade.five
#print axioms Rainbow.Blade.five

#check Rainbow.Fan.mono
#print axioms Rainbow.Fan.mono

#check Rainbow.butterfly_iff
#print axioms Rainbow.butterfly_iff

#check Rainbow.fan_transversals
#print axioms Rainbow.fan_transversals

#check Rainbow.fan_blocks
#print axioms Rainbow.fan_blocks

#check Rainbow.fan_ring
#print axioms Rainbow.fan_ring

#check Rainbow.Ranks.Port.reverse
#print axioms Rainbow.Ranks.Port.reverse

#check Rainbow.Ranks.shade
#print axioms Rainbow.Ranks.shade

#check Rainbow.Ranks.leaf
#print axioms Rainbow.Ranks.leaf

#check Rainbow.Ranks.twoSteps
#print axioms Rainbow.Ranks.twoSteps

#check Rainbow.Ranks.SparseSide.cut
#print axioms Rainbow.Ranks.SparseSide.cut

#check Rainbow.Ranks.reflected
#print axioms Rainbow.Ranks.reflected

#check Rainbow.Ranks.window
#print axioms Rainbow.Ranks.window

run_cmd do
  let env ← getEnv
  let mut decls : Std.HashSet Name := {}
  for moduleName in env.header.moduleNames, info in env.header.moduleData do
    if (`Rainbow).isPrefixOf moduleName then
      for id in info.constNames do decls := decls.insert id
  if decls.isEmpty then throwError "Empty library"
  let action : CollectAxioms.M Unit := decls.toArray.forM CollectAxioms.collect
  let (_, state) := (action.run env).run {}
  for ax in state.axioms do
    unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
      throwError "Unapproved axiom {ax}"
  logInfo m!"PASS transitive axiom audit for {decls.size} declarations, union {state.axioms}"
