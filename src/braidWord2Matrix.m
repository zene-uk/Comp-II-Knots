function planarMatrix = braidWord2Matrix(braidWord)
%Initialise variables
n = max(abs(braidWord)) + 1; %Number of strings
m = length(braidWord); %Number of crossings
planarMatrix = zeros(m,4); %Setup of planar matrix
index = 1; %Track which column the program is currently in
count = 1; %Track the label the current string has
tops = zeros(1,n); %Setup the list of the labels at the top/bottom of each column

%Main loop to assign each crossing the correct labels
for i = 1:n %Loop through once for each column
    tops(index) = count; %Sets the label of the top of the current column
    for j = 1:m %Loop through every crossing
        %Check if the crossing affects the current column
        if abs(braidWord(j)) == index
            %Check the sign of the crossing
            if braidWord(j) > 0
                %Assign labels to the crossing in the planar matrix
                planarMatrix(j,2) = count;
                planarMatrix(j,4) = count + 1;           
            else
                planarMatrix(j,1) = count;
                planarMatrix(j,3) = count + 1;
            end
            %Increment the index and count due to a positive crossing
            index = index + 1;
            count = count + 1;
        elseif abs(braidWord(j)) == index - 1
            if braidWord(j) > 0
                planarMatrix(j,1) = count;
                planarMatrix(j,3) = count + 1;       
            else
                planarMatrix(j,4) = count;
                planarMatrix(j,2) = count + 1;
            end
            %Increment the count but decrement the index due to a negative crossing
            index = index - 1;
            count = count + 1;
        end
    end
    %Assign the same label to the top and bottom of the current column if it already exists
    if tops(index) ~= 0
        planarMatrix(planarMatrix == count) = tops(index);
        index = find(tops == 0, 1); %Find the next column to start labelling in the case of multiple links
    end
end
end
