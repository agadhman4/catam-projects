function[U_array] = invasion_process_3d(n_steps)
N = 2*n_steps;
visited = sparse(N*N, N);
origin_x = round(N/2);
origin_y = round(N/2);
origin_z = round(N/2);
directions = [1,0,0;-1,0,0;0,1,0;0,-1,0;0,0,1;0,0,-1];
visited(origin_x + (origin_y - 1)*N, origin_z) = true;
U_array = zeros(1,n_steps);
boundary_x = zeros(1,6*n_steps);
boundary_y = zeros(1,6*n_steps);
boundary_z = zeros(1,6*n_steps);
boundary_U = zeros(1,6*n_steps);
nb_edges = 0;
for i = 1:6
    new_x = origin_x + directions(i, 1);
    new_y = origin_y + directions(i, 2);
    new_z = origin_z + directions(i, 3);
    nb_edges = nb_edges + 1;
    boundary_x(nb_edges) = new_x;
    boundary_y(nb_edges) = new_y;
    boundary_z(nb_edges) = new_z;
    boundary_U(nb_edges) = rand;
end
step = 1;
while step <= n_steps
    [U_min,idx] = min(boundary_U(1:nb_edges));
    curr_x = boundary_x(idx);
    curr_y = boundary_y(idx);
    curr_z = boundary_z(idx);
    boundary_x(idx) = boundary_x(nb_edges);
    boundary_y(idx) = boundary_y(nb_edges);
    boundary_z(idx) = boundary_z(nb_edges);
    boundary_U(idx) = boundary_U(nb_edges);
    nb_edges = nb_edges - 1;
    if visited(curr_x + (curr_y - 1)*N, curr_z) == true
        continue;
    end
    visited(curr_x + (curr_y - 1)*N, curr_z) = true;
    U_array(step) = U_min;
    for i = 1:6
        new_x = curr_x + directions(i,1);
        new_y = curr_y + directions(i,2);
        new_z = curr_z + directions(i,3);
        if visited(new_x + (new_y - 1)*N, new_z) == false
            nb_edges = nb_edges+1;
            boundary_x(nb_edges) = new_x;
            boundary_y(nb_edges) = new_y;
            boundary_z(nb_edges) = new_z;
            boundary_U(nb_edges) = rand;
        end
    end
    step = step + 1;
end
end