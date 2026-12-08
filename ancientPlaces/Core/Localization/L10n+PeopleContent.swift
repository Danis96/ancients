//
//  L10n+PeopleContent.swift
//  ancientPlaces
//

// Content for the built-in peoples. Hard-coded content is user-facing, so it is localized too.
// Facts checked against Britannica, World History Encyclopedia, Harvard Giza Project, university and
// archaeology-magazine sources. Interpretations that scholars still debate are worded as such.

import Foundation

extension L10n {
    enum Peoples {
        enum Egyptians {
            static let name = LocalizedStringResource("peoples.egyptians.name", defaultValue: "Ancient Egyptians", comment: "Name of the people Ancient Egyptians")
            static let subtitle = LocalizedStringResource("peoples.egyptians.subtitle", defaultValue: "Nile Valley civilization", comment: "Short description under the name of the people Ancient Egyptians")
            static let period = LocalizedStringResource("peoples.egyptians.period", defaultValue: "c. 3100–30 BCE", comment: "Approximate time span of the people Ancient Egyptians, in years BCE")
            static let region = LocalizedStringResource("peoples.egyptians.region", defaultValue: "Nile Valley, Egypt", comment: "Region where the people Ancient Egyptians lived")
            static let summary = LocalizedStringResource("peoples.egyptians.summary", defaultValue: "The ancient Egyptians lived along the Nile, whose yearly flood made farming possible in a narrow green strip between deserts. Ruled by pharaohs, they built a state with hieroglyphic writing, a trained administration and monumental tombs. The Giza pyramids and Djoser's Step Pyramid date to the Old Kingdom (c. 2686–2181 BCE).", comment: "Summary paragraph about the people Ancient Egyptians")
            static let religion = LocalizedStringResource("peoples.egyptians.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Ancient Egyptians")
            static let religionSummary = LocalizedStringResource("peoples.egyptians.religionSummary", defaultValue: "Egyptians worshipped many gods. In the Old Kingdom the sun god Ra was the chief state god, and Osiris, god of the dead, was growing in importance. The Pyramid Texts, among the oldest known religious writings, describe the king joining Ra in the afterlife. What ordinary workers believed is much less documented.", comment: "Paragraph about the religion of the people Ancient Egyptians")
            static let imageCaption = LocalizedStringResource("peoples.egyptians.imageCaption", defaultValue: "Wall painting from the tomb of Nebamun, Thebes (c. 1350 BCE)", comment: "Caption under the photo of the people Egyptians: what the photo shows")
        }
        enum NeolithicBritons {
            static let name = LocalizedStringResource("peoples.neolithicBritons.name", defaultValue: "Neolithic Britons", comment: "Name of the people Neolithic Britons")
            static let subtitle = LocalizedStringResource("peoples.neolithicBritons.subtitle", defaultValue: "Early farmers of Britain", comment: "Short description under the name of the people Neolithic Britons")
            static let period = LocalizedStringResource("peoples.neolithicBritons.period", defaultValue: "c. 4000–2500 BCE", comment: "Approximate time span of the people Neolithic Britons, in years BCE")
            static let region = LocalizedStringResource("peoples.neolithicBritons.region", defaultValue: "Britain", comment: "Region where the people Neolithic Britons lived")
            static let summary = LocalizedStringResource("peoples.neolithicBritons.summary", defaultValue: "Farming reached Britain around 4000 BCE, brought by migrants whose ancestors came from Anatolia and travelled west along the Mediterranean. DNA studies suggest the builders of Stonehenge were their descendants. They kept cattle, grew crops and raised large monuments. Around 2500 BCE, newcomers of the Bell Beaker culture largely replaced them.", comment: "Summary paragraph about the people Neolithic Britons")
            static let religion = LocalizedStringResource("peoples.neolithicBritons.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Neolithic Britons")
            static let religionSummary = LocalizedStringResource("peoples.neolithicBritons.religionSummary", defaultValue: "No writing survives, so their beliefs are inferred from monuments and burials. Stonehenge's alignment with the solstices and its link to burials suggest rituals tied to the seasons and the dead, but this is interpretation, not proof.", comment: "Paragraph about the religion of the people Neolithic Britons")
            static let imageCaption = LocalizedStringResource("peoples.neolithicBritons.imageCaption", defaultValue: "Skara Brae, a Neolithic village in Orkney", comment: "Caption under the photo of the people NeolithicBritons: what the photo shows")
        }
        enum GobekliTepeBuilders {
            static let name = LocalizedStringResource("peoples.goboklitepeBuilders.name", defaultValue: "Göbekli Tepe builders", comment: "Name of the people Göbekli Tepe builders")
            static let subtitle = LocalizedStringResource("peoples.goboklitepeBuilders.subtitle", defaultValue: "Hunter-gatherer builders", comment: "Short description under the name of the people Göbekli Tepe builders")
            static let period = LocalizedStringResource("peoples.goboklitepeBuilders.period", defaultValue: "c. 9500–8000 BCE", comment: "Approximate time span of the people Göbekli Tepe builders, in years BCE")
            static let region = LocalizedStringResource("peoples.goboklitepeBuilders.region", defaultValue: "Southeastern Anatolia, Turkey", comment: "Region where the people Göbekli Tepe builders lived")
            static let summary = LocalizedStringResource("peoples.goboklitepeBuilders.summary", defaultValue: "The people who raised the T-shaped pillars of Göbekli Tepe are generally thought to have been hunter-gatherers, since farming villages had not yet appeared. Little sign of everyday housing was found on the hilltop, so it is often seen as a ceremonial gathering place. Who exactly built it, and whether people later settled there, is still debated.", comment: "Summary paragraph about the people Göbekli Tepe builders")
            static let religion = LocalizedStringResource("peoples.goboklitepeBuilders.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Göbekli Tepe builders")
            static let religionSummary = LocalizedStringResource("peoples.goboklitepeBuilders.religionSummary", defaultValue: "No texts exist. Carvings of foxes, boars, snakes and birds, and animal bones left from feasts, point to shared ceremonies, possibly linked to the dead. What the carved figures meant, whether gods, spirits or ancestors, is unknown.", comment: "Paragraph about the religion of the people Göbekli Tepe builders")
            static let imageCaption = LocalizedStringResource("peoples.goboklitepeBuilders.imageCaption", defaultValue: "A carved animal on a pillar at Göbekli Tepe", comment: "Caption under the photo of the people GobekliTepeBuilders: what the photo shows")
        }
        enum JerichoVillagers {
            static let name = LocalizedStringResource("peoples.jerichoVillagers.name", defaultValue: "Early Jericho villagers", comment: "Name of the people Early Jericho villagers")
            static let subtitle = LocalizedStringResource("peoples.jerichoVillagers.subtitle", defaultValue: "Pre-Pottery Neolithic community", comment: "Short description under the name of the people Early Jericho villagers")
            static let period = LocalizedStringResource("peoples.jerichoVillagers.period", defaultValue: "c. 9500–6000 BCE", comment: "Approximate time span of the people Early Jericho villagers, in years BCE")
            static let region = LocalizedStringResource("peoples.jerichoVillagers.region", defaultValue: "Jordan Valley, West Bank", comment: "Region where the people Early Jericho villagers lived")
            static let summary = LocalizedStringResource("peoples.jerichoVillagers.summary", defaultValue: "Jericho's first settlers lived in round mudbrick houses beside a spring, in one of the earliest known permanent villages. They built a stone wall and tower and combined hunting and gathering with early farming. Earlier Natufian hunter-gatherers of the region are often seen as their ancestors, though that link is debated.", comment: "Summary paragraph about the people Early Jericho villagers")
            static let religion = LocalizedStringResource("peoples.jerichoVillagers.religion", defaultValue: "Ancestor veneration (debated)", comment: "Short name of the religion of the people Early Jericho villagers")
            static let religionSummary = LocalizedStringResource("peoples.jerichoVillagers.religionSummary", defaultValue: "Later, in the Pre-Pottery Neolithic B, people at Jericho kept the skulls of the dead and covered them in plaster, shaping faces and sometimes adding shell eyes. Many archaeologists read this as ancestor veneration. The skulls include women and children, so the practice may have been more varied than a cult of elders.", comment: "Paragraph about the religion of the people Early Jericho villagers")
            static let imageCaption = LocalizedStringResource("peoples.jerichoVillagers.imageCaption", defaultValue: "Plastered skull found near Jericho, Jordan Archaeological Museum", comment: "Caption under the photo of the people JerichoVillagers: what the photo shows")
        }
        enum MaltaTempleBuilders {
            static let name = LocalizedStringResource("peoples.maltaTempleBuilders.name", defaultValue: "Temple builders of Malta", comment: "Name of the people Temple builders of Malta")
            static let subtitle = LocalizedStringResource("peoples.maltaTempleBuilders.subtitle", defaultValue: "Neolithic island farmers", comment: "Short description under the name of the people Temple builders of Malta")
            static let period = LocalizedStringResource("peoples.maltaTempleBuilders.period", defaultValue: "c. 3600–2500 BCE", comment: "Approximate time span of the people Temple builders of Malta, in years BCE")
            static let region = LocalizedStringResource("peoples.maltaTempleBuilders.region", defaultValue: "Malta and Gozo", comment: "Region where the people Temple builders of Malta lived")
            static let summary = LocalizedStringResource("peoples.maltaTempleBuilders.summary", defaultValue: "A small farming society on the Maltese islands raised some of the oldest free-standing stone buildings known, including Ġgantija on Gozo. The whole temple culture likely numbered no more than about 10,000 people. Their monuments are well preserved, but little is known about their daily lives.", comment: "Summary paragraph about the people Temple builders of Malta")
            static let religion = LocalizedStringResource("peoples.maltaTempleBuilders.religion", defaultValue: "Unknown (goddess link debated)", comment: "Short name of the religion of the people Temple builders of Malta")
            static let religionSummary = LocalizedStringResource("peoples.maltaTempleBuilders.religionSummary", defaultValue: "The temples held altars, carved stone and many statuettes of large-bodied figures. Some scholars saw a mother goddess linked to fertility. Others note that the sex of the figures is often unclear and call the idea unproven. Animal bones suggest feasts or sacrifices outside the temples.", comment: "Paragraph about the religion of the people Temple builders of Malta")
            static let imageCaption = LocalizedStringResource("peoples.maltaTempleBuilders.imageCaption", defaultValue: "The Sleeping Lady, a clay figurine from Ħal Saflieni, Malta", comment: "Caption under the photo of the people MaltaTempleBuilders: what the photo shows")
        }
        enum BoyneFarmers {
            static let name = LocalizedStringResource("peoples.boyneFarmers.name", defaultValue: "Boyne Valley farmers", comment: "Name of the people Boyne Valley farmers")
            static let subtitle = LocalizedStringResource("peoples.boyneFarmers.subtitle", defaultValue: "Neolithic Irish tomb builders", comment: "Short description under the name of the people Boyne Valley farmers")
            static let period = LocalizedStringResource("peoples.boyneFarmers.period", defaultValue: "c. 4000–2500 BCE", comment: "Approximate time span of the people Boyne Valley farmers, in years BCE")
            static let region = LocalizedStringResource("peoples.boyneFarmers.region", defaultValue: "County Meath, Ireland", comment: "Region where the people Boyne Valley farmers lived")
            static let summary = LocalizedStringResource("peoples.boyneFarmers.summary", defaultValue: "A farming community in the Boyne Valley raised Newgrange about 5,000 years ago. Genetic studies suggest Ireland's first farmers migrated from the continent and replaced the earlier hunter-gatherers. Daily life is little known, even though the monuments are huge. A 2025 DNA study suggested a ruling elite, but other researchers dispute this.", comment: "Summary paragraph about the people Boyne Valley farmers")
            static let religion = LocalizedStringResource("peoples.boyneFarmers.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Boyne Valley farmers")
            static let religionSummary = LocalizedStringResource("peoples.boyneFarmers.religionSummary", defaultValue: "No writing survives, so beliefs are inferred. Passage tombs held the remains of the dead, and the passage at Newgrange is lit by the midwinter sunrise, which suggests rituals tied to death and the seasons. Later Irish legend linked the mound to the Tuatha Dé Danann, but that is folklore, not evidence about its builders.", comment: "Paragraph about the religion of the people Boyne Valley farmers")
            static let imageCaption = LocalizedStringResource("peoples.boyneFarmers.imageCaption", defaultValue: "Spiral carvings on a kerbstone at Newgrange", comment: "Caption under the photo of the people BoyneFarmers: what the photo shows")
        }
        enum IndusPeople {
            static let name = LocalizedStringResource("peoples.indusPeople.name", defaultValue: "Indus Valley people", comment: "Name of the people Indus Valley people")
            static let subtitle = LocalizedStringResource("peoples.indusPeople.subtitle", defaultValue: "Bronze Age urban civilization", comment: "Short description under the name of the people Indus Valley people")
            static let period = LocalizedStringResource("peoples.indusPeople.period", defaultValue: "c. 3300–1300 BCE", comment: "Approximate time span of the people Indus Valley people, in years BCE")
            static let region = LocalizedStringResource("peoples.indusPeople.region", defaultValue: "Indus basin, Pakistan and India", comment: "Region where the people Indus Valley people lived")
            static let summary = LocalizedStringResource("peoples.indusPeople.summary", defaultValue: "The people of the Indus Valley Civilization built planned cities with brick houses and drains, used standard weights and traded widely. Mohenjo-daro and Harappa were the largest cities, each home to tens of thousands of people. Their script has not been deciphered, so much about them is uncertain.", comment: "Summary paragraph about the people Indus Valley people")
            static let religion = LocalizedStringResource("peoples.indusPeople.religion", defaultValue: "Unknown", comment: "Short name of the religion of the people Indus Valley people")
            static let religionSummary = LocalizedStringResource("peoples.indusPeople.religionSummary", defaultValue: "Because the script is undeciphered, their beliefs are unclear. Evidence includes the Great Bath, possibly used for ritual washing, clay figurines often called mother goddesses, and seals showing animals and figures. Links to later Hindu traditions have been suggested but remain speculative.", comment: "Paragraph about the religion of the people Indus Valley people")
            static let imageCaption = LocalizedStringResource("peoples.indusPeople.imageCaption", defaultValue: "Seals of the Indus Valley Civilization", comment: "Caption under the photo of the people IndusPeople: what the photo shows")
        }
        enum Sumerians {
            static let name = LocalizedStringResource("peoples.sumerians.name", defaultValue: "Sumerians", comment: "Name of the people Sumerians")
            static let subtitle = LocalizedStringResource("peoples.sumerians.subtitle", defaultValue: "City-state builders of Mesopotamia", comment: "Short description under the name of the people Sumerians")
            static let period = LocalizedStringResource("peoples.sumerians.period", defaultValue: "c. 4500–2000 BCE", comment: "Approximate time span of the people Sumerians, in years BCE")
            static let region = LocalizedStringResource("peoples.sumerians.region", defaultValue: "Southern Mesopotamia, Iraq", comment: "Region where the people Sumerians lived")
            static let summary = LocalizedStringResource("peoples.sumerians.summary", defaultValue: "The Sumerians lived in independent city-states such as Ur, Uruk and Lagash between the Tigris and the Euphrates. By about 3000 BCE they had developed cuneiform, one of the earliest writing systems, and they built temple towers called ziggurats. The Great Ziggurat of Ur was built under King Ur-Nammu.", comment: "Summary paragraph about the people Sumerians")
            static let religion = LocalizedStringResource("peoples.sumerians.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Sumerians")
            static let religionSummary = LocalizedStringResource("peoples.sumerians.religionSummary", defaultValue: "Sumerians worshipped many gods, and each city had its own patron. Ur's patron was Nanna, the moon god, whose shrine crowned the ziggurat. Other major gods included An (sky), Enlil (wind), Enki (fresh water and wisdom) and Inanna (love and war).", comment: "Paragraph about the religion of the people Sumerians")
            static let imageCaption = LocalizedStringResource("peoples.sumerians.imageCaption", defaultValue: "War panel of the Standard of Ur", comment: "Caption under the photo of the people Sumerians: what the photo shows")
        }
        enum Minoans {
            static let name = LocalizedStringResource("peoples.minoans.name", defaultValue: "Minoans", comment: "Name of the people Minoans")
            static let subtitle = LocalizedStringResource("peoples.minoans.subtitle", defaultValue: "Bronze Age seafarers of Crete", comment: "Short description under the name of the people Minoans")
            static let period = LocalizedStringResource("peoples.minoans.period", defaultValue: "c. 3000–1100 BCE", comment: "Approximate time span of the people Minoans, in years BCE")
            static let region = LocalizedStringResource("peoples.minoans.region", defaultValue: "Crete, Greece", comment: "Region where the people Minoans lived")
            static let summary = LocalizedStringResource("peoples.minoans.summary", defaultValue: "The Minoans were a Bronze Age people of Crete, known for their painted palaces such as Knossos, sea trade across the eastern Mediterranean and a script, Linear A, that is still undeciphered. Their name comes from the legendary King Minos and was given to them by the archaeologist Arthur Evans.", comment: "Summary paragraph about the people Minoans")
            static let religion = LocalizedStringResource("peoples.minoans.religion", defaultValue: "Goddess worship (interpretations vary)", comment: "Short name of the religion of the people Minoans")
            static let religionSummary = LocalizedStringResource("peoples.minoans.religionSummary", defaultValue: "Many scholars see a goddess as central to Minoan religion, with priestesses prominent in ritual. The famous snake figurines from Knossos date to about 1600 BCE, but whether they show a goddess or a priestess is debated. The 'Great Mother Goddess' picture is now seen as partly shaped by early 20th-century ideas.", comment: "Paragraph about the religion of the people Minoans")
            static let imageCaption = LocalizedStringResource("peoples.minoans.imageCaption", defaultValue: "Snake goddess figurines from Knossos, Heraklion Archaeological Museum", comment: "Caption under the photo of the people Minoans: what the photo shows")
        }
    }
}
