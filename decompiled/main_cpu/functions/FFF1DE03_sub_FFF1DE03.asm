; ============================================================================
; Function: sub_FFF1DE03
; Address:  0xFFF1DE03 - 0xFFF1DE4F (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1DECC (sub_FFF1DE4F) [Code_Near_Jump]
;   <- 0xFFF1DF27 (sub_FFF1DECF) [Code_Near_Call]
; ============================================================================

sub_FFF1DE03:
  ; XREF IN: 0xFFF1DECC(Code_Near_Jump), 0xFFF1DF27(Code_Near_Call)
  FFF1DE03  FB5240D90000      mov.l   #byte_D940, r5  ; XREF OUT: 0x0000D940:byte_D940
  FFF1DE09  FB42ACD50000      mov.l   #byte_D5AC, r4  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF1DE0F  F55021            btst    #0, 21h[r5].b
  FFF1DE12  FCDB32            scgeu.l r3
  FFF1DE15  F447              btst    #7, [r4].b
  FFF1DE17  FCDB52            scgeu.l r5
  FFF1DE1A  4735              cmp     r3, r5
  FFF1DE1C  200F              beq.b   loc_FFF1DE2B  ; XREF OUT: 0xFFF1DE2B:loc_FFF1DE2B
  FFF1DE1E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1DE24  F055              bset    #5, [r5].b
  FFF1DE26  7C03              btst    #0, r3
  FFF1DE28  FCFC42            bmgeu   #7, [r4].b
loc_FFF1DE2B:
  ; XREF IN: 0xFFF1DE1C(Code_Near_Jump)
  FFF1DE2B  FB32B9B50000      mov.l   #byte_B5B9, r3  ; XREF OUT: 0x0000B5B9:byte_B5B9
  FFF1DE31  F445              btst    #5, [r4].b
  FFF1DE33  FCDB52            scgeu.l r5
  FFF1DE36  EF52              mov.l   r5, r2
  FFF1DE38  F430              btst    #0, [r3].b
  FFF1DE3A  FCDB52            scgeu.l r5
  FFF1DE3D  4752              cmp     r5, r2
  FFF1DE3F  200F              beq.b   loc_FFF1DE4E  ; XREF OUT: 0xFFF1DE4E:loc_FFF1DE4E
  FFF1DE41  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1DE47  F055              bset    #5, [r5].b
  FFF1DE49  F430              btst    #0, [r3].b
  FFF1DE4B  FCF442            bmgeu   #5, [r4].b
loc_FFF1DE4E:
  ; XREF IN: 0xFFF1DE3F(Code_Near_Jump)
  FFF1DE4E  02                rts
