#include "MyPlayerController.h"
#include "Engine/World.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"

void AMyPlayerController::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
        InputComponent->BindAction("Jump", IE_Released, this, &AMyPlayerController::StopJumping);

        InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
    }
}

void AMyPlayerController::Jump()
{
    ACharacter* ControlledCharacter = GetCharacter();
    if (ControlledCharacter)
    {
        ControlledCharacter->Jump();
    }
}

void AMyPlayerController::StopJumping()
{
    ACharacter* ControlledCharacter = GetCharacter();
    if (ControlledCharacter)
    {
        ControlledCharacter->StopJumping();
    }
}

void AMyPlayerController::MoveForward(float Value)
{
    ACharacter* ControlledCharacter = GetCharacter();
    if (ControlledCharacter && Value != 0.0f)
    {
        // The '1.0' here is a scale factor for the movement speed
        ControlledCharacter->AddMovementInput(FVector::ForwardVector, Value * 1.0f);
    }
}

void AMyPlayerController::MoveRight(float Value)
{
    ACharacter* ControlledCharacter = GetCharacter();
    if (ControlledCharacter && Value != 0.0f)
    {
        // The '1.0' here is a scale factor for the movement speed
        ControlledCharacter->AddMovementInput(FVector::RightVector, Value * 1.0f);
    }
}