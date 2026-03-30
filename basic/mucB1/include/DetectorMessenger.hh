#ifndef DetectorMessager_h
#define DetectorMessager_h 1

#include "G4UImessenger.hh"
#include "G4UIcmdWithAString.hh"

namespace B1{
class DetectorConstruction;
class DetectorMessenger : public G4UImessenger {
public:
    DetectorMessenger(DetectorConstruction*);
    ~DetectorMessenger();

    virtual void SetNewValue(G4UIcommand*, G4String);

private:
    DetectorConstruction* fDetector;

    G4UIcmdWithAString* fReadGDMLCmd;
};
}

#endif
