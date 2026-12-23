; ============================================================================
; Function: sub_FFF4265D
; Address:  0xFFF4265D - 0xFFF42681 (size=36 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF09F5F (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EFD6 (sub_FFF1EFD2) [Code_Near_Call]
;   <- 0xFFF29031 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF4219E (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF42694 (sub_FFF42681) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF053C3 (sub_FFF053C3) [Code_Near_Call]
;   -> 0xFFF42747 (sub_FFF42747) [Code_Near_Jump]
; ============================================================================

sub_FFF4265D:
  ; XREF IN: 0xFFF09F5F(Code_Near_Call), 0xFFF1EFD6(Code_Near_Call), 0xFFF29031(Code_Near_Call), 0xFFF4219E(Code_Near_Call)
  FFF4265D  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42663  F457              btst    #7, [r5].b
  FFF42665  17                beq.s   loc_FFF4266C  ; XREF OUT: 0xFFF4266C:loc_FFF4266C
  FFF42666  055D2DFC          bsr.a   sub_FFF053C3  ; XREF OUT: 0xFFF053C3:sub_FFF053C3
  FFF4266A  2E03              bra.b   loc_FFF4266D  ; XREF OUT: 0xFFF4266D:loc_FFF4266D
loc_FFF4266C:
  ; XREF IN: 0xFFF42665(Code_Near_Jump)
  FFF4266C  02                rts
loc_FFF4266D:
  ; XREF IN: 0xFFF4266A(Code_Near_Jump), 0xFFF42694(Code_Near_Jump)
  FFF4266D  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF42673  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42679  F84500            mov.w   #0, [r4]
  FFF4267C  F05F              bclr    #7, [r5].b
  FFF4267E  38C900            bra.w   sub_FFF42747  ; XREF OUT: 0xFFF42747:sub_FFF42747
