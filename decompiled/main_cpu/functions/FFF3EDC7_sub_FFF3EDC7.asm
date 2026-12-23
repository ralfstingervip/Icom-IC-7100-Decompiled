; ============================================================================
; Function: sub_FFF3EDC7
; Address:  0xFFF3EDC7 - 0xFFF3EDF6 (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3EEDA (sub_FFF3EED3) [Code_Near_Call]
;   <- 0xFFF3EEE5 (sub_FFF3EEE5) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Jump]
; ============================================================================

sub_FFF3EDC7:
  ; XREF IN: 0xFFF3EEDA(Code_Near_Call), 0xFFF3EEE5(Code_Near_Call)
  FFF3EDC7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EDCD  F457              btst    #7, [r5].b
  FFF3EDCF  2021              beq.b   loc_FFF3EDF0  ; XREF OUT: 0xFFF3EDF0:loc_FFF3EDF0
  FFF3EDD1  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EDD7  F05F              bclr    #7, [r5].b
  FFF3EDD9  5845              movu.b  [r4], r5
  FFF3EDDB  6105              cmp     #0, r5
  FFF3EDDD  FCD040            sceq.b  [r4]
  FFF3EDE0  3951FC            bsr.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
  FFF3EDE3  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EDE9  5845              movu.b  [r4], r5
  FFF3EDEB  6105              cmp     #0, r5
  FFF3EDED  FCD040            sceq.b  [r4]
loc_FFF3EDF0:
  ; XREF IN: 0xFFF3EDCF(Code_Near_Jump)
  FFF3EDF0  393CFF            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EDF3  383EFC            bra.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
