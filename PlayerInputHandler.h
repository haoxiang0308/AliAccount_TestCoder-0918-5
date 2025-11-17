#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * APlayerInputHandler class handles player input in Unreal Engine
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Input mapping functions
	void SetupInputBinding();

	// Movement input functions
	void MoveForward(float Value);
	void MoveRight(float Value);

	// Action input functions
	void Jump();
	void Fire();

private:
	// Cached references to input component
	class UInputComponent* CachedInputComponent;

};