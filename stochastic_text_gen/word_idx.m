function retval = word_idx (distinct_wds)
    % return the word_idx dictionary HINT: containers.Map
    retval = containers.Map('KeyType', 'char', 'ValueType', 'double');
    for i = 1:length(distinct_wds)
        retval(distinct_wds{i}) = i;
    end
endfunction
