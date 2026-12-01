if GTK.platform?(:web)
  DR.dlopen "boot"
  DR.dlopen "canvas"
end
DR.dlopen "eclair"

CHIP_WIDTH = 100

SUB_SPRITE = {
  w: 100,
  h: 100,
  path: "sprites/sub.png",
  anchor_x: 0.5,
  anchor_y: 0.4
}

PLAYER_SPRITE = {
  w: 100,
  h: 100,
  path: "sprites/explorer.png",
  anchor_x: 0.5,
  anchor_y: 0.4
}

EMPTY_CHIP_SPRITE = {
  w: 100,
  h: 100,
  path: "sprites/blank.png",
  anchor_x: 0.5,
  anchor_y: 0.5
}

CHIP_SPRITES_BACK = {
  1 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level1_back.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  2 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level2_back.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  3 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level3_back.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  4 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level4_back.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  }
}

CHIP_SPRITES_FRONT = {
  1 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level1_front.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  2 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level2_front.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  3 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level3_front.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  },
  4 => {
    w: CHIP_WIDTH,
    h: CHIP_WIDTH,
    path: "sprites/level4_front.png",
    anchor_x: 0.5,
    anchor_y: 0.5
  }
}

LEVEL1_CHIPS = [
  { type: 'chip', level: 1, value: 0 },
  { type: 'chip', level: 1, value: 0 },
  { type: 'chip', level: 1, value: 1 },
  { type: 'chip', level: 1, value: 1 },
  { type: 'chip', level: 1, value: 2 },
  { type: 'chip', level: 1, value: 2 },
  { type: 'chip', level: 1, value: 3 },
  { type: 'chip', level: 1, value: 3 },
]
LEVEL2_CHIPS = [
  { type: 'chip', level: 2, value: 4 },
  { type: 'chip', level: 2, value: 4 },
  { type: 'chip', level: 2, value: 5 },
  { type: 'chip', level: 2, value: 5 },
  { type: 'chip', level: 2, value: 6 },
  { type: 'chip', level: 2, value: 6 },
  { type: 'chip', level: 2, value: 7 },
  { type: 'chip', level: 2, value: 7 },
]
LEVEL3_CHIPS = [
  { type: 'chip', level: 3, value: 8 },
  { type: 'chip', level: 3, value: 8 },
  { type: 'chip', level: 3, value: 9 },
  { type: 'chip', level: 3, value: 9 },
  { type: 'chip', level: 3, value: 10 },
  { type: 'chip', level: 3, value: 10 },
  { type: 'chip', level: 3, value: 11 },
  { type: 'chip', level: 3, value: 11 },
]
LEVEL4_CHIPS = [
  { type: 'chip', level: 4, value: 12 },
  { type: 'chip', level: 4, value: 12 },
  { type: 'chip', level: 4, value: 13 },
  { type: 'chip', level: 4, value: 13 },
  { type: 'chip', level: 4, value: 14 },
  { type: 'chip', level: 4, value: 14 },
  { type: 'chip', level: 4, value: 15 },
  { type: 'chip', level: 4, value: 15 },
]

FIRST_BUTTON_BORDER = {
  x: 500,
  y: 180,
  w: 280,
  h: 80
}
FIRST_BUTTON_LABEL = {
  x: FIRST_BUTTON_BORDER.x + FIRST_BUTTON_BORDER.w/2,
  y: FIRST_BUTTON_BORDER.y + FIRST_BUTTON_BORDER.h/2,
  size_enum: 4,
  anchor_x: 0.5,
  anchor_y: 0.5,
}

SECOND_BUTTON_BORDER = {
  x: 800,
  y: 180,
  w: 280,
  h: 80
}
SECOND_BUTTON_LABEL = {
  x: SECOND_BUTTON_BORDER.x + SECOND_BUTTON_BORDER.w/2,
  y: SECOND_BUTTON_BORDER.y + SECOND_BUTTON_BORDER.h/2,
  size_enum: 4,
  anchor_x: 0.5,
  anchor_y: 0.5,
}

READOUT_BORDER = {
  x: 500,
  y: 30,
  w: 700,
  h: 120
}
READOUT_LABEL = {
  x: READOUT_BORDER.x + 10,
  y: READOUT_BORDER.y + READOUT_BORDER.h - 10,
  size_enum: 3,
}

BOARD_BORDER = {
  x: 40, y: 290,
  w: 1190, h: 325,
}

OXYGEN_BORDER = {
  x: 40, y: 615,
  w: 1190, h: 100,
}

BAG_BORDER = {
  x: 50, y: 50,
  w: 400, h: 200,
}

# possible states are: "Start", "ReduceAir", "Turn", "Roll", "Search"
UI_MAP = {
  Start: {
    start: { up: :board, left: :bag, border: FIRST_BUTTON_BORDER },
    board: { down: :start, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :start, border: BAG_BORDER }
  },
  ReduceAir: {
    confirm: { up: :board, left: :bag, border: FIRST_BUTTON_BORDER  },
    board: { down: :confirm, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :confirm, border: BAG_BORDER }
  },
  Turn: {
    continue: { up: :board, left: :bag, right: :turn, border: FIRST_BUTTON_BORDER  },
    turn: { up: :board, left: :continue, border: SECOND_BUTTON_BORDER },
    board: { down: :continue, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :continue, border: BAG_BORDER }
  },
  Roll: {
    roll: { up: :board, left: :bag, border: FIRST_BUTTON_BORDER  },
    board: { down: :roll, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :roll, border: BAG_BORDER }
  },
  SearchChip: {
    continue: { up: :board, left: :bag, right: :pickup, border: FIRST_BUTTON_BORDER  },
    pickup: { up: :board, left: :continue, border: SECOND_BUTTON_BORDER },
    board: { down: :continue, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :continue, border: BAG_BORDER }
  },
  SearchBlank: {
    continue: { up: :board, left: :bag, right: :drop, border: FIRST_BUTTON_BORDER  },
    drop: { up: :board, left: :continue, border: SECOND_BUTTON_BORDER },
    board: { down: :continue, up: :oxygen, border: BOARD_BORDER },
    oxygen: { down: :board, border: OXYGEN_BORDER },
    bag: { up: :board, right: :continue, border: BAG_BORDER }
  }
}

def getSelectionText args, repeatInstructions=false
  introText = "Welcome to Deep Sea Adventure! "
  startText = "Start Game button selected. Press enter to start."
  navText = " Press up to view the board, and press left to view your bag. Press v to swap between speech modes."
  if args.state.selection == :start
    if !args.state.hasHeardStartReadout || repeatInstructions
      args.state.hasHeardStartReadout = true
      return introText + startText + navText
    end

    return startText
  end

  if args.state.turnState == :Confirmation
    return args.state.confirmationMessages[0]
  end

  if args.state.selection == :bag
    bagText = "Bag selected. You have #{args.state.player.chips.length} chips. You will lose #{args.state.player.chips.length} oxygen on moving."
    navText = " Press up to see the board and right to look at available actions."
    if !args.state.hasHeardBagReadout || repeatInstructions
      args.state.hasHeardBagReadout = true
      return bagText + navText
    end

    return bagText
  end

  if args.state.selection == :board
    boardText = "Board selected."
    spaceText = "You are on the sub."
    if args.state.player.space > 0
      spaceType = args.state.spaces[args.state.player.space][0].type
      spaceDescription = 'You are on top of '
      spaceLevel = args.state.spaces[args.state.player.space][0].level
      if spaceType == 'chip'
        spaceDescription += "a level #{spaceLevel} chip."
      elsif spaceType == 'chip-stack'
        spaceDescription += "a stack of N chips."
      end
      nextText = ""

      spaceAfterPlayer = args.state.spaces[args.state.player.space..args.state.spaces.length]
      nextLevelIndex = spaceAfterPlayer.find_index { |space| space[0].level != spaceLevel }
      nextLevelLevel = spaceAfterPlayer[nextLevelIndex][0].level
      nextLevelType = spaceAfterPlayer[nextLevelIndex][0].type
      spacesToNextLevel = nextLevelIndex
      if args.state.player.facing == 'diving'
        if nextLevelType == 'chip-stack'
          nextText = "You are #{spacesToNextLevel} spaces away from a chip-stack"
        else
          nextText = "You are #{spacesToNextLevel} spaces away from a level #{nextLevelLevel} chip."
        end
      end

      spaceText = " You are #{args.state.player.space} spaces away from the sub. #{spaceDescription} #{nextText}"
    end
    navText = " Press up to view air levels, press down to see available actions."
    if !args.state.hasHeardBoardReadout || repeatInstructions
      args.state.hasHeardBoardReadout = true
      return boardText + spaceText + navText
    end

    return boardText + spaceText
  end

  if args.state.selection == :oxygen
    oxygenText = "Air Level selected. You have #{args.state.airLevel} units of air left. You'll lose #{args.state.player.chips.length} units on the next move."
    navText = " Press down to view the board."
    if !args.state.hasHeardAirReadout || repeatInstructions
      args.state.hasHeardAirReadout = true
      return oxygenText + navText
    end

    return oxygenText
  end

  if args.state.selection == :roll
    rollText = "Roll button selected. Press to roll dice and move. "
    weighText = ""
    if args.state.player.chips.length > 0
      weighText = "You have #{args.state.player.chips.length} chips weighing you down."
    end
    navText = " Press up to view the board, and press left to view your bag."
    if !args.state.hasHeardRollReadout || repeatInstructions
      args.state.hasHeardRollReadout = true
      return rollText + weighText + navText
    end

    return rollText + weighText
  end

  if args.state.turnState == :SearchChip && args.state.selection == :continue
    continueText = "One of two actions - Continue button selected, press to skip picking up this chip."
    navText = " Press right to view pickup option."
    if !args.state.hasHeardPickupReadout || repeatInstructions
      args.state.hasHeardPickupReadout = true
      return continueText + navText
    end

    return continueText
  end

  if args.state.turnState == :SearchChip && args.state.selection == :pickup
    chipDescription = ""
    chip = args.state.spaces[args.state.player.space][0]
    if chip.type == 'chip-stack'
      chipDescription = 'chip stack'
    elsif chip.type == 'chip'
      chipDescription = "level #{chip.level} chip"
    end
    pickupText = "Second Action - Pickup button selected, press to grab this #{chipDescription}."
    return pickupText
  end

  if args.state.turnState == :SearchBlank && args.state.selection == :continue
    continueText = "One of two actions - Continue button selected, press to continue moving."
    navText = " Press right to view drop option."
    if !args.state.hasHeardDropReadout || repeatInstructions
      args.state.hasHeardDropReadout = true
      return continueText + navText
    end

    return continueText
  end

  if args.state.turnState == :SearchBlank && args.state.selection == :drop
    chipDescription = ""
    chip = args.state.spaces[args.state.player.space][0]
    pickupText = "Second Action - Drop Piece button selected, press to drop a piece."
    return pickupText
  end

  if args.state.turnState == :ReduceAir && args.state.selection == :confirm
    airText = "You have #{args.state.player.chips.length} chips, which reduces your air by #{args.state.player.chips.length}. Your current air level is #{args.state.airLevel}. Press enter to continue."
    return airText
  end

  if args.state.turnState == :Turn && args.state.selection == :continue
    continueText = "One of two actions - Continue Diving button selected, press to keep searching for treasure. "
    navText = " Press right to view turn around option."

    if !args.state.hasHeardTurnReadout || repeatInstructions
      args.state.hasHeardTurnReadout = true
      return continueText + navText
    end

    return continueText
  end

  if args.state.turnState == :Turn && args.state.selection == :turn
    turnText = "Second Action - Turn Around and start heading back to the sub. You are #{args.state.player.space} spaces away from the sub."
    return turnText
  end

  return ''
end

def buildSpacesArray
  shuffledLevel1Chips = LEVEL1_CHIPS.shuffle
  shuffledLevel2Chips = LEVEL2_CHIPS.shuffle
  shuffledLevel3Chips = LEVEL3_CHIPS.shuffle
  shuffledLevel4Chips = LEVEL4_CHIPS.shuffle

  orderedChips = shuffledLevel1Chips + shuffledLevel2Chips + shuffledLevel3Chips + shuffledLevel4Chips

  # give all chips a random rotation
  orderedChips.each do |chip|
    chip.angle = rand(360)
  end

  # wrap each chip in an array (since a single space can have multiple chips + the player)
  orderedChipStacks = orderedChips.map { |chip| [chip] }
end

def rollDice
  return [Numeric.rand(1..3), Numeric.rand(1..3)]
end

def scoreChips args
  chipScore = 0
  totalChips = 0

  args.state.player.chips.each do |chip|
    if chip.type == 'chip'
      args.state.player.scored_chips << chip
      chipScore += chip.value
      totalChips += 1
    end
    if chip.type == 'chip-stack'
      # todo
    end
  end

  args.state.player.chips = []
  args.state.confirmationMessages << "Scored #{chipScore} points from #{totalChips} chips. Press enter to continue."
end

def onStartGameSelected args
  args.state.turnState = :Roll
  args.state.selection = :roll
end

def onAdvanceState args
  # pop the first confirmation message
  args.state.confirmationMessages.shift()

  # if we have proc-able messages, run those before continuing
  while args.state.confirmationMessages[0].is_a?(Proc)
    args.state.confirmationMessages[0].call()
    args.state.confirmationMessages.shift()
  end

  # if we have more messages, go to the next one;
  # otherwise advance to the next state
  if args.state.confirmationMessages.length > 0
    # do nothing
  else
    args.state.turnState = args.state.nextTurnState
    args.state.selection = args.state.nextSelection
  end
end

def onReduceAirConfirmed args
  # if air was already 0, then end round
  if args.state.airLevel < 1
    args.state.turnState = :RoundEnd
  else
    # reduce air
    args.state.airLevel -= args.state.player.chips.length

    # if they haven't turned around, allow them to now
    if args.state.player.facing == 'diving'
      args.state.turnState = :Turn
      args.state.selection = :continue
    else
      args.state.turnState = :Roll
      args.state.selection = :roll
    end
  end
end

def onTurnAroundSelected args
  args.state.player.facing = 'surfacing'

  args.state.turnState = :Confirmation
  args.state.confirmationMessages = ["Turning back to the sub! Press enter to continue."]

  args.state.nextTurnState = :Roll
  args.state.nextSelection = :roll
end

def onTurnAroundSkipped args
  args.state.turnState = :Roll
  args.state.selection = :roll
end

def onRollSelected args
  # roll and save it to player state
  rolledDice = rollDice()
  args.state.player.lastRoll = rolledDice
  rollValue = rolledDice[0] + rolledDice[1]

  # determine how many spaces we move
  spacesMoved = [rollValue - args.state.player.chips.length, 0].max

  # if we are surfacing, flip the spacesMoved
  if args.state.player.facing == 'surfacing'
    spacesMoved = -spacesMoved
  end

  # cap to the start and end of the board
  newSpace = args.state.player.space + spacesMoved
  newSpace = [newSpace, 0].max
  newSpace = [newSpace, args.state.spaces.length].min

  # move the player piece
  args.state.spaces[args.state.player.space].pop()
  args.state.spaces[newSpace] << { type: 'player' }
  args.state.player.space = newSpace

  args.state.turnState = :Confirmation
  args.state.confirmationMessages = ["Rolled a #{rolledDice[0]} and #{rolledDice[1]}. Moved #{(spacesMoved).abs} spaces and landed on space #{args.state.player.space}. Press enter to continue."]

  # if they are back on the sub, end round (otherwise, search)
  if args.state.player.space == 0
    args.state.confirmationMessages << "Landed back on the sub, scoring points. Press enter to continue."
    args.state.confirmationMessages << -> () { scoreChips(args) }
    args.state.nextTurnState = :RoundEnd
  else
    # check if we are on a chip or a blank
    if args.state.spaces[args.state.player.space][0].type == 'blank'
      args.state.nextTurnState = :SearchBlank
      args.state.nextSelection = :continue
    else
      args.state.nextTurnState = :SearchChip
      args.state.nextSelection = :continue
    end
  end
end

def onSearchSkipped args
  args.state.turnState = :ReduceAir
  args.state.selection = :confirm
end

def onSearchPickUp args
  # pull the first token from the stack
  token = args.state.spaces[args.state.player.space].shift()
  args.state.player.chips << token

  # put a blank chip on the stack
  args.state.spaces[args.state.player.space].unshift({ type: 'blank' })

  args.state.turnState = :Confirmation
  if token.type == 'chip'
    args.state.confirmationMessages = ["Picked up level #{token.level} chip. Press enter to continue."]
  elsif token.type == 'chip-stack'
    args.state.confirmationMessages = ["Picked up level chip stack. Press enter to continue."]
  else
    args.state.confirmationMessages = []
  end

  args.state.nextTurnState = :ReduceAir
  args.state.nextSelection = :confirm
end

def onSearchDropChip args
  args.state.turnState = :BagSelect
end

def onBagDropSelection args
  # remove the blank chip
  args.state.spaces[args.state.player.space].shift()

  # remove the selected bag chip from bag
  mockBagIndex = 3 # TODO
  token = args.state.player.chips[mockBagIndex]
  args.state.player.chips.delete_at(mockBagIndex)

  # put that chip on the player's space
  args.state.spaces[args.state.player.space].unshift(token)

  args.state.turnState = :BagSelect
end

def drawCursor args
  # draw the  cursor
  currentSelection = UI_MAP.dig(args.state.turnState, args.state.selection)

  # if we don't have a selection (e.g. on confirmation phases)
  # draw nothing
  if currentSelection == nil
    return
  end

  selectionBorder = currentSelection.border

  cursorColor = { r: 84, g: 107, b: 207 }
  cursorGap = 3
  cursorWidth = 6

  # top edge
  args.outputs.sprites << {
    x: selectionBorder.x - (cursorWidth + cursorGap),
    y: selectionBorder.y + selectionBorder.h + cursorGap,
    w: selectionBorder.w + ((cursorWidth + cursorGap)*2),
    h: cursorWidth,
    path: :solid,
    **cursorColor
  }

  # bottom edge
  args.outputs.sprites << {
    x: selectionBorder.x - (cursorWidth + cursorGap),
    y: selectionBorder.y - (cursorWidth + cursorGap),
    w: selectionBorder.w + ((cursorWidth + cursorGap)*2),
    h: cursorWidth,
    path: :solid,
    **cursorColor
  }

  # left edge
  args.outputs.sprites << {
    x: selectionBorder.x - (cursorWidth + cursorGap),
    y: selectionBorder.y - (cursorWidth + cursorGap),
    w: cursorWidth,
    h: selectionBorder.h + (cursorWidth + cursorGap)*2,
    path: :solid,
    **cursorColor
  }

  # right edge
  args.outputs.sprites << {
    x: selectionBorder.x + selectionBorder.w + cursorGap,
    y: selectionBorder.y - (cursorWidth + cursorGap),
    w: cursorWidth,
    h: selectionBorder.h + (cursorWidth + cursorGap)*2,
    path: :solid,
    **cursorColor
  }
end

module Main
  def tick args
    if !args.state.gameStarted
      args.state.gameStarted = true
      init(args)
      puts 'game started'
    end

    input(args)
    draw(args)
  end

  def init args

    # set the route we should send speech to
    args.state.eclair_route = :prefer_screen_reader
    if GTK.platform?(:web)
      # if we are on web, default to synthesizer only
      args.state.eclair_route = :synthesizer_only
    end
    FFI::Eclair.set_route(args.state.eclair_route)

    # default air level
    args.state.airLevel ||= 25
    args.state.round ||= 1

    # state of the turn
    # possible states are: "Start", "ReduceAir", "Turn", "Roll", "SearchChip" / "SearchBlank"
    args.state.turnState ||= :Start
    args.state.selection ||= :start
    args.state.readout ||= getSelectionText(args)
    args.state.lastReadout ||= ""

    # pull the initial round of chips
    args.state.spaces ||= []
    if (args.state.spaces.length == 0)
      # empty starting space for players
      args.state.spaces.unshift([{ type: 'sub' }, { type: 'player' }])
      # and the spaces for all the chips!
      args.state.spaces.concat(buildSpacesArray())
    end

    # put the player on the first space
    args.state.player ||= { facing: 'diving', chips: [], scored_chips: [], space: 0 }
  end

  def input args
    # handle navigating between controls
    navKey = [:up, :down, :left, :right].find { |key| args.inputs.keyboard.key_up.send(key) }
    if navKey
      turnState = args.state.turnState
      currentSelection = args.state.selection

      puts "turnState #{turnState}"
      puts "currentSelection #{currentSelection}"
      puts "navKey #{navKey}"

      newSelection = UI_MAP.dig(turnState, currentSelection, navKey)

      if newSelection
        args.state.selection = newSelection
        args.state.readout = getSelectionText(args)
        puts "newSelection #{newSelection}"
      end
    end

    # handle selecting the current action
    selectKey = [:enter, :space].find { |key| args.inputs.keyboard.key_up.send(key) }
    turnState = args.state.turnState
    selection = args.state.selection
    if selectKey
      if turnState == :Confirmation
        onAdvanceState(args)
        args.state.readout = getSelectionText(args)
      elsif selection == :start
        onStartGameSelected(args)
        args.state.readout = getSelectionText(args)
      elsif selection == :roll
        onRollSelected(args)
        args.state.readout = getSelectionText(args)
      elsif ((turnState == :SearchChip || turnState == :SearchBlank)  && selection == :continue)
        onSearchSkipped(args)
        args.state.readout = getSelectionText(args)
      elsif turnState == :SearchChip && selection == :pickup
        onSearchPickUp(args)
        args.state.readout = getSelectionText(args)
      elsif turnState == :SearchBlank && selection == :drop
        onSearchDropChip(args)
        args.state.readout = getSelectionText(args)
      elsif turnState == :ReduceAir && selection == :confirm
        onReduceAirConfirmed(args)
        args.state.readout = getSelectionText(args)
      elsif turnState == :Turn && selection == :continue
        onTurnAroundSkipped(args)
        args.state.readout = getSelectionText(args)
      elsif turnState == :Turn && selection == :turn
        onTurnAroundSelected(args)
        args.state.readout = getSelectionText(args)
      end

      puts "turnState #{args.state.turnState}"
      puts "selection #{args.state.selection}"
    end

    # handle switching eclair routes
    if args.inputs.keyboard.key_up.v
      if args.state.eclair_route == :prefer_screen_reader
        args.state.eclair_route = :screen_reader_only
      elsif args.state.eclair_route == :screen_reader_only
        args.state.eclair_route = :synthesizer_only
      elsif args.state.eclair_route == :synthesizer_only
        if GTK.platform?(:web)
          # if we are on web, swap between synth and screen reader only
          args.state.eclair_route = :screen_reader_only
        else
          args.state.eclair_route = :prefer_screen_reader
        end
      end

      FFI::Eclair.set_route(args.state.eclair_route)
      args.state.readout = "Switching to #{args.state.eclair_route} for speech"
    end
  end

  def draw args
    drawCursor(args)

    # draw the air levels
    circleWidth = 44
    circleHeight = 44

    26.times do |index|
      spritePath = "sprites/air_level_space.png"
      if (index == args.state.airLevel)
        spritePath = "sprites/air_level_marker.png"
      end
      args.outputs.labels << {
        x:  1190 - (index * circleWidth),
        y: 700,
        text: index
      }
      args.outputs.sprites << {
        x: 1200 - (index * circleWidth),
        y: 650,
        w: circleWidth,
        h: circleHeight,
        path: spritePath,
        anchor_x: 0.5,
        anchor_y: 0.5
      }
    end

    # draw the chips
    placingRight = true
    lastX = 00
    lastY = 550
    args.state.spaces.each_with_index do |space, spaceIndex|
      # place this chip to the right (or left of the last one)
      if (placingRight)
        lastX += CHIP_WIDTH
      else
        lastX -= CHIP_WIDTH
      end

      # if we hit some boundary, start going the other way
      if ( (placingRight and lastX > 1100) or
            (!placingRight and lastX < 100) )

        # push this chip a little to the left or right
        if (placingRight)
          lastX -= 50
        else
          lastX += 50
        end
        placingRight = !placingRight
        lastY -= 100
      end

      space.each do |token|
        # check the token type to determine what to render
        if (token.type == 'sub')
          args.outputs.sprites << {
            x: lastX,
            y: lastY,
            **SUB_SPRITE
          }
        end

        if (token.type == 'player')
          facingRight = placingRight
          if args.state.player.facing == 'surfacing'
            facingRight = !facingRight
          end
          args.outputs.sprites << {
            x: lastX,
            y: lastY,
            flip_horizontally: facingRight,
            **PLAYER_SPRITE
          }
        end

        if (token.type == 'chip')
          chip = token
          chipSprite = CHIP_SPRITES_BACK[chip.level]
          args.outputs.sprites << {
            x: lastX,
            y: lastY,
            angle: chip.angle,
            **chipSprite
          }
        end

        if (token.type == 'blank')
          args.outputs.sprites << {
            x: lastX,
            y: lastY,
            **EMPTY_CHIP_SPRITE
          }
        end

        if (token.type == 'chip-stack')
          # todo
        end
      end
    end

    # draw bag
    args.outputs.labels << {
      x: 50,
      y: 280,
      text: "Bag",
      size_enum: 4
    }
    args.outputs.borders << {
      **BAG_BORDER,
    }

    # draw controls
    if (args.state.turnState == :Start)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Start Game",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }
    end

    if (args.state.turnState == :Roll)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Roll Dice",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }
    end

    if (args.state.turnState == :SearchChip)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Continue",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }

      args.outputs.labels << {
        **SECOND_BUTTON_LABEL,
        text: "Pick up",
      }
      args.outputs.borders << {
        **SECOND_BUTTON_BORDER,
      }
    end

    if (args.state.turnState == :SearchBlank)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Continue",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }

      args.outputs.labels << {
        **SECOND_BUTTON_LABEL,
        text: "Drop Piece",
      }
      args.outputs.borders << {
        **SECOND_BUTTON_BORDER,
      }
    end

    if (args.state.turnState == :ReduceAir)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Reduce Air",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }
    end

    if (args.state.turnState == :Turn)
      args.outputs.labels << {
        **FIRST_BUTTON_LABEL,
        text: "Continue Diving",
      }
      args.outputs.borders << {
        **FIRST_BUTTON_BORDER,
      }

      args.outputs.labels << {
        **SECOND_BUTTON_LABEL,
        text: "Turn Around",
      }
      args.outputs.borders << {
        **SECOND_BUTTON_BORDER,
      }
    end

    # draw the readout
    args.outputs.borders << {
      **READOUT_BORDER
    }
    readoutSplit = String.wrapped_lines args.state.readout,
                                        50
    args.outputs.labels << readoutSplit.map_with_index do |line, index|
      {
        **READOUT_LABEL,
        y: READOUT_LABEL.y - (index*24),
        text: line
      }
    end

    # Draw hidden chips in bag
    chipX = CHIP_WIDTH/2 + BAG_BORDER.x + 5
    chipY = BAG_BORDER.y + BAG_BORDER.h - 5 - CHIP_WIDTH/2
    args.state.player.chips.each do | chip |
      if (chip.type == 'chip')
        chipSprite = CHIP_SPRITES_BACK[chip.level]
        args.outputs.sprites << {
          x: chipX,
          y: chipY,
          angle: chip.angle,
          **chipSprite
        }
      end

      if (chip.type == 'chip-stack')
        # todo
      end

      chipX += CHIP_WIDTH*0.6
    end

    # Draw visible chips in bag
    scoredChipX = CHIP_WIDTH/2 + BAG_BORDER.x + 5
    scoredChipY = BAG_BORDER.y + (BAG_BORDER.h/2) - 5 - CHIP_WIDTH/2
    args.state.player.scored_chips.each do | chip |
      if (chip.type == 'chip')
        chipSprite = CHIP_SPRITES_FRONT[chip.level]
        args.outputs.sprites << {
          x: scoredChipX,
          y: scoredChipY,
          angle: chip.angle,
          **chipSprite
        }
        args.outputs.labels << {
          x: scoredChipX,
          y: scoredChipY,
          text: chip.value,
          anchor_x: 0.5,
          anchor_y: 0.5,
          size_enum: 5
        }
      end

      scoredChipX += CHIP_WIDTH*0.6
    end

    if args.state.readout != args.state.lastReadout
      # clear any wait between announcements
      args.outputs.a11y_clear_pending_notifications!

      # announce any new readout
      # args.outputs.a11y[:readout] = {
      #   a11y_text: args.state.readout,
      #   a11y_trait: :notification
      # }
      FFI::Eclair.speak(args.state.readout)

      args.state.lastReadout = args.state.readout
    end

  end
end
