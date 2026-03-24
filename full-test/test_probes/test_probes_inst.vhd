	component test_probes is
		port (
			probe  : in  std_logic_vector(15 downto 0) := (others => 'X'); -- probe
			source : out std_logic_vector(0 downto 0)                      -- source
		);
	end component test_probes;

	u0 : component test_probes
		port map (
			probe  => CONNECTED_TO_probe,  --  probes.probe
			source => CONNECTED_TO_source  -- sources.source
		);

