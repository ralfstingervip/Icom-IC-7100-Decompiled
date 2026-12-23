; ============================================================================
; Function: sub_FFF65851
; Address:  0xFFF65851 - 0xFFF6586A (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF65851:
  FFF65851  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF65857  5845              movu.b  [r4], r5
  FFF65859  6105              cmp     #0, r5
  FFF6585B  200E              beq.b   loc_FFF65869  ; XREF OUT: 0xFFF65869:loc_FFF65869
  FFF6585D  6605              mov.l   #0, r5
  FFF6585F  C345              mov.b   r5, [r4]
  FFF65861  FB42BD1A0100      mov.l   #byte_11ABD, r4  ; XREF OUT: 0x00011ABD:byte_11ABD
  FFF65867  C345              mov.b   r5, [r4]
loc_FFF65869:
  ; XREF IN: 0xFFF6585B(Code_Near_Jump)
  FFF65869  02                rts
