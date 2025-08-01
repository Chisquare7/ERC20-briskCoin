// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract TokenERC20 {
    string public tokenName;
    string public tokenSymbol;
    uint8 public immutable tokenDecimals;
    uint256 public immutable totalSupply;

    mapping(address => uint256) private balances;
    mapping(address => mapping(address => uint256)) private allowances;

    event Transfer(address indexed sender, address indexed receiver, uint256 amount);
    event Approval(address indexed owner, address indexed spender, uint256 amount);

    constructor(string memory _name, string memory _symbol, uint256 _initialSupply) {
        require(bytes(_name).length > 0, "Token name cannot be empty");
        require(bytes(_symbol).length > 0, "Token symbol cannot be empty");
        require(_initialSupply > 0, "Initial supply must be greater than 0");

        tokenName = _name;
        tokenSymbol = _symbol;
        tokenDecimals = 18;
        totalSupply = _initialSupply * 10 ** tokenDecimals;

        balances[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    // Functionalities that returns the token balance of an account
    function getBalance(address account) public view returns (uint256) {
        require(account != address(0), "Invalid address");
        return balances[account];
    }

    // Functionalities that transfers tokens from sender to recipient
    function transferTokens(address recipient, uint256 amount) public returns (bool) {
        require(recipient != address(0), "Recipient cannot be zero address");
        require(amount > 0, "Amount must be greater than 0");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
        balances[recipient] += amount;

        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    // Functionalities that transfers tokens on behalf of another account, using allowance
    function transferTokensFrom(address sender, address recipient, uint256 amount) public returns (bool) {
        require(sender != address(0), "Sender cannot be zero address");
        require(recipient != address(0), "Recipient cannot be zero address");
        require(amount > 0, "Amount must be greater than 0");
        require(balances[sender] >= amount, "Insufficient balance of sender");
        require(allowances[sender][msg.sender] >= amount, "Allowance exceeded");

        balances[sender] -= amount;
        balances[recipient] += amount;
        allowances[sender][msg.sender] -= amount;

        emit Transfer(sender, recipient, amount);
        return true;
    }

    // Functionalities that approves spender to use sender's tokens up to a certain amount
    function approveSpender(address spender, uint256 amount) public returns (bool) {
        require(spender != address(0), "Spender cannot be zero address");

        allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    // Functionalities that increases allowance for a spender
    function increaseAllowance(address spender, uint256 addedValue) public returns (bool) {
        require(spender != address(0), "Spender cannot be zero address");

        allowances[msg.sender][spender] += addedValue;
        emit Approval(msg.sender, spender, allowances[msg.sender][spender]);
        return true;
    }

    // Functionalities that decreases allowance for a spender
    function decreaseAllowance(address spender, uint256 subtractedValue) public returns (bool) {
        require(spender != address(0), "Spender cannot be zero address");

        uint256 currentAllowance = allowances[msg.sender][spender];
        require(currentAllowance >= subtractedValue, "Decreased allowance below zero");

        allowances[msg.sender][spender] = currentAllowance - subtractedValue;
        emit Approval(msg.sender, spender, allowances[msg.sender][spender]);
        return true;
    }

    // Functionalities that burns tokens from sender's balance
    function burnTokens(uint256 amount) public returns (bool) {
        require(amount > 0, "Burn amount must be greater than 0");
        require(balances[msg.sender] >= amount, "Insufficient balance to burn");

        balances[msg.sender] -= amount;
        emit Transfer(msg.sender, address(0), amount);
        return true;
    }

    // Functionalities that returns current allowance for a spender from an owner
    function getAllowance(address owner, address spender) public view returns (uint256) {
        require(owner != address(0), "Owner cannot be zero address");
        require(spender != address(0), "Spender cannot be zero address");
        return allowances[owner][spender];
    }
}