#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	SetupInputBinding();
}

void APlayerInputHandler::SetupInputBinding()
{
	// Get the enhanced input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the mapping context to the subsystem
		// Subsystem->AddMappingContext(InputMappingContext, 0);
	}

	// Get the input component
	if (UEnhancedInputComponent* PlayerInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		CachedInputComponent = PlayerInputComponent;

		// Bind actions for movement
		// PlayerInputComponent->BindAction("MoveForward", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		// PlayerInputComponent->BindAction("MoveRight", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
		
		// Bind actions for actions
		// PlayerInputComponent->BindAction("Jump", ETriggerEvent::Triggered, this, &APlayerInputHandler::Jump);
		// PlayerInputComponent->BindAction("Fire", ETriggerEvent::Triggered, this, &APlayerInputHandler::Fire);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	// Handle forward movement
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Handle right movement
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump action
	// ACharacter* Character = Cast<ACharacter>(GetPawn());
	// if (Character)
	// {
	// 	Character->Jump();
	// }
}

void APlayerInputHandler::Fire()
{
	// Handle fire action
	// Implement firing logic here
}