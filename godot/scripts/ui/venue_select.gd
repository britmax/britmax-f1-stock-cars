class_name VenueSelect
extends Control
# AI concept aerial renders for venue selection (not real photos).
const SHEETS := [
	"res://assets/aerial/media-generation-ai-generated-photo-quality-aer-0-88323933-f01f-4862-8538-42bb9c4d7366.webp",
	"res://assets/aerial/media-generation-ai-generated-photo-quality-aer-0-1e138d4f-27e9-4aad-8047-dc76b19a5073.webp",
	"res://assets/aerial/media-generation-ai-generated-photo-quality-aer-0-4876e5fc-4ed0-4410-9424-562b2208381d.webp",
	"res://assets/aerial/media-generation-ai-generated-photo-quality-aer-0-eb4c7d19-808e-48f2-8ad5-b884558745bc.webp",
]
const VENUES := ["Coventry","Belle Vue","Long Eaton","Leicester","Scunthorpe","Kings Lynn","Sheffield","Northampton","Buxton","Hednesford Hills","Mildenhall","Mendips","Skegness","Aldershot","Foxhall","Cowdenbeath","Lochgelly","Knockhill Tri-Oval","Ringwood","Grimley","Brampton","Swaffham","Trent","Venray","Texel","Blauwhuis","Natschbach","Leicester Speedway","Oxford Speedway"]
signal venue_chosen(name: String)
func _ready() -> void:
	theme = MetallicMuddyTheme.make_theme()
