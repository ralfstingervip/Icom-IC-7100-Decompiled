; ============================================================================
; Function: sub_FFF13F05
; Address:  0xFFF13F05 - 0xFFF13F29 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4098E (sub_FFF40970) [Code_Near_Call]
; ============================================================================

sub_FFF13F05:
  ; XREF IN: 0xFFF4098E(Code_Near_Call)
  FFF13F05  7621FF01          and     #1FFh, r1
  FFF13F09  72130008          add     #800h, r1, r3
  FFF13F0D  EF35              mov.l   r3, r5
  FFF13F0F  66C4              mov.l   #0Ch, r4
loc_FFF13F11:
  ; XREF IN: 0xFFF13F1D(Code_Near_Jump)
  FFF13F11  7CB5              btst    #0Bh, r5
  FFF13F13  16                beq.s   loc_FFF13F19  ; XREF OUT: 0xFFF13F19:loc_FFF13F19
  FFF13F14  FD78D5750C        xor     #0C75h, r5
loc_FFF13F19:
  ; XREF IN: 0xFFF13F13(Code_Near_Jump)
  FFF13F19  6C15              shll    #1, r5
  FFF13F1B  6014              sub     #1, r4
  FFF13F1D  21F4              bne.b   loc_FFF13F11  ; XREF OUT: 0xFFF13F11:loc_FFF13F11
  FFF13F1F  7625FF0F          and     #0FFFh, r5
  FFF13F23  FDCB51            shll    #0Bh, r5, r1
  FFF13F26  5731              or      r3, r1
  FFF13F28  02                rts
