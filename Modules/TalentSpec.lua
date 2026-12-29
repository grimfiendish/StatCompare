
function StatCompare_CountSelectedTalents(sharedTalents)
	local tree = { 0, 0, 0 }
	if sharedTalents then
		for _, talent in ipairs(sharedTalents) do
			tree[talent.tab] = (tree[talent.tab] or 0) + talent.rank
		end
		return tree
	end
	for i = 1, GetNumTalentTabs() do
		local selectedTalents = 0

		for j = 1,  GetNumTalents(i) do
			local  _, _, _, _, rank = GetTalentInfo(i, j) 
			if rank then
				selectedTalents = selectedTalents + rank
			end
		end
		tree[i] = selectedTalents
    end
	return tree
end

function StatCompare_GetTalentSynopsis(sharedTalents)
	local synopsis = ""
	for _, count in StatCompare_CountSelectedTalents() do
		if synopsis ~= "" then synopsis = synopsis .. "/" .. count
		else synopsis = count
		end
	end
	return synopsis
end

function StatCompare_GetTalentSpecToolTipText(sharedTalents)
	return GREEN_FONT_COLOR_CODE.."\n\n"..STATCOMPARE_TALENT_SPECIALIZATION..":"..FONT_COLOR_CODE_CLOSE.."\n" .. STATCOMPARE_TEXT_INDENT1 ..StatCompare_GetTalentSynopsis(sharedTalents);
end
