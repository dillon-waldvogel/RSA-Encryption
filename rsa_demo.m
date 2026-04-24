function rsa_demo()

    fprintf('rsa encryption demo\n\n');

    % step 1 get primes
    fprintf('step 1: choose two prime numbers\n');

    p = get_prime_input('enter first prime number (p): ');

while p <= 3
    fprintf('x p must be greater than 3. try again.\n');
    p = get_prime_input('enter first prime number (p): ');
end

while true
    q = get_prime_input('enter second prime number (q): ');

    if q == p
        fprintf('x q must be different from p. try again.\n');

    elseif q <= 3
        fprintf('x q must be greater than 3. try again.\n');

    else
        break;
    end
end
  

    n     = p * q;
    phi_n = (p - 1) * (q - 1);

    fprintf('\n  n = p x q = %d x %d = %d\n', p, q, n);
    fprintf('  phi(n) = (p-1)(q-1) = %d x %d = %d\n\n', p-1, q-1, phi_n);

    % step 2 choose e
    fprintf('step 2: choose public key exponent e\n');
    fprintf('  requirements: 1 < e < phi(n)=%d  and  gcd(e, phi(n)) = 1\n', phi_n);
    print_e_hints(phi_n);

    while true
        e = get_integer_input('enter e: ');
        if e <= 1
            fprintf('  x e must be greater than 1.\n');
        elseif e >= phi_n
            fprintf('  x e must be less than phi(n) = %d.\n', phi_n);
        elseif gcd(e, phi_n) ~= 1
            fprintf('  x gcd(%d, %d) = %d. not coprime. try again.\n', ...
                     e, phi_n, gcd(e, phi_n));
            print_e_hints(phi_n);
        else
            fprintf('  + gcd(%d, %d) = 1. valid!\n\n', e, phi_n);
            break;
        end
    end

    % compute private key d
    d = mod_inverse(e, phi_n);

    fprintf('  public  key: (e=%d, n=%d)\n', e, n);
    fprintf('  private key: (d=%d, n=%d)\n\n', d, n);

    % step 3 enter message
    fprintf('step 3: enter message to encrypt\n');
    fprintf('  note: each character is encrypted by its ascii value.\n');
    fprintf('  requirement: n=%d must be greater than every ascii value used.\n', n);
    fprintf('  printable ascii goes up to 126 so n must be greater than 126\n\n');

    M_text = '';
    M_vals = [];

    while true
        M_text = input('  enter your message: ', 's');
        if isempty(M_text)
            fprintf('  x message cannot be empty.\n');
            continue;
        end

        M_vals  = double(M_text);
        max_val = max(M_vals);

        if n <= max_val
            fprintf('  x n=%d is too small. it must be greater than %d (ascii of "%s").\n', ...
                     n, max_val, M_text(M_vals == max_val));
            fprintf('    choose larger primes so that n is greater than 126.\n\n');
            fprintf('  restarting key generation\n\n');

            % restart step 1
            fprintf('step 1: choose two prime numbers\n');
            p = get_prime_input('enter first prime number (p): ');
            while true
                q = get_prime_input('enter second prime number (q): ');
                if q == p
                    fprintf('  x q must be different from p. try again.\n');
                else
                    break;
                end
            end
            n     = p * q;
            phi_n = (p - 1) * (q - 1);
            fprintf('\n  n = p x q = %d x %d = %d\n', p, q, n);
            fprintf('  phi(n) = (p-1)(q-1) = %d x %d = %d\n\n', p-1, q-1, phi_n);

            % restart step 2
            fprintf('step 2: choose public key exponent e\n');
            fprintf('  requirements: 1 < e < phi(n)=%d  and  gcd(e, phi(n)) = 1\n', phi_n);
            print_e_hints(phi_n);
            while true
                e = get_integer_input('enter e: ');
                if e <= 1
                    fprintf('  x e must be greater than 1.\n');
                elseif e >= phi_n
                    fprintf('  x e must be less than phi(n) = %d.\n', phi_n);
                elseif gcd(e, phi_n) ~= 1
                    fprintf('  x gcd(%d, %d) = %d. not coprime. try again.\n', ...
                             e, phi_n, gcd(e, phi_n));
                    print_e_hints(phi_n);
                else
                    fprintf('  + gcd(%d, %d) = 1. valid!\n\n', e, phi_n);
                    break;
                end
            end
            d = mod_inverse(e, phi_n);
            fprintf('  public  key: (e=%d, n=%d)\n', e, n);
            fprintf('  private key: (d=%d, n=%d)\n\n', d, n);
            fprintf('step 3: enter message to encrypt\n');
            fprintf('  requirement: n=%d must be greater than every ascii value used.\n\n', n);

        else
            fprintf('  + all ascii values are less than n=%d. valid!\n\n', n);
            break;
        end
    end

    % step 4 encrypt
    fprintf('step 4: encrypting\n');
    fprintf('  formula: C = M^e mod n\n\n');

    C_vals = zeros(1, length(M_vals));
    fprintf('  %-10s %-12s %-12s\n', 'char', 'ascii (M)', 'encrypted (C)');
    fprintf('  %-10s %-12s %-12s\n', '....', '.........',  '..............');
    for i = 1:length(M_vals)
        C_vals(i) = mod_pow(M_vals(i), e, n);
        fprintf('  %-10s %-12d %-12d\n', M_text(i), M_vals(i), C_vals(i));
    end

    fprintf('\n  encrypted values: [');
    fprintf('%d ', C_vals);
    fprintf(']\n\n');

    % step 5 decrypt
    fprintf('step 5: decrypting\n');
    fprintf('  formula: M = C^d mod n\n\n');

    D_vals = zeros(1, length(C_vals));
    fprintf('  %-12s %-14s %-12s\n', 'encrypted (C)', 'decrypted (M)', 'char');
    fprintf('  %-12s %-14s %-12s\n', '.............',  '.............', '....');
    for i = 1:length(C_vals)
        D_vals(i) = mod_pow(C_vals(i), d, n);
        fprintf('  %-12d %-14d %-12s\n', C_vals(i), D_vals(i), char(D_vals(i)));
    end

    recovered = char(D_vals);

    % step 6 summary
    fprintf('\n  summary\n');
    fprintf('  original  : %s\n', M_text);
    fprintf('  encrypted : ['); fprintf('%d ', C_vals); fprintf(']\n');
    fprintf('  decrypted : %s\n', recovered);

    if strcmp(M_text, recovered)
        fprintf('\n  + decryption successful! message fully recovered.\n\n');
    else
        fprintf('\n  x something went wrong. messages do not match.\n\n');
    end

end


% input helper functions

function p = get_prime_input(prompt_msg)
    while true
        val = get_integer_input(prompt_msg);
        if val < 2
            fprintf('  x must be >= 2 to be prime.\n');
        elseif ~is_prime(val)
            fprintf('  x %d is not a prime number. try again.\n', val);
        else
            fprintf('  + %d is prime.\n', val);
            p = val;
            return;
        end
    end
end

function val = get_integer_input(prompt_msg)
    while true
        raw = input(['  ' prompt_msg], 's');
        num = str2double(raw);
        if isnan(num) || floor(num) ~= num || num <= 0
            fprintf('  x invalid input. please enter a positive integer.\n');
        else
            val = double(num);
            return;
        end
    end
end

function result = is_prime(n)
    if n < 2
        result = false; return;
    end
    if n == 2
        result = true;  return;
    end
    if mod(n, 2) == 0
        result = false; return;
    end
    for i = 3:2:floor(sqrt(double(n)))
        if mod(n, i) == 0
            result = false; return;
        end
    end
    result = true;
end

function print_e_hints(phi_n)
    % prints 6 valid values of e to help the user
    fprintf('  hint: valid values of e include: ');
    count = 0;
    for hint = 2:phi_n-1
        if gcd(hint, phi_n) == 1
            fprintf('%d ', hint);
            count = count + 1;
            if count == 6
                break;
            end
        end
    end
    fprintf('\n');
end


% math helper functions

function d = mod_inverse(e, phi)
    [~, d, ~] = extended_gcd(e, phi);
    d = mod(d, phi);
end

function [g, x, y] = extended_gcd(a, b)
    if b == 0
        g = a; x = 1; y = 0;
    else
        [g, x1, y1] = extended_gcd(b, mod(a, b));
        x = y1;
        y = x1 - floor(a / b) * y1;
    end
end

function result = mod_pow(base, exp, m)
    result = 1;
    base   = mod(base, m);
    while exp > 0
        if mod(exp, 2) == 1
            result = mod(result * base, m);
        end
        exp  = floor(exp / 2);
        base = mod(base * base, m);
    end
end