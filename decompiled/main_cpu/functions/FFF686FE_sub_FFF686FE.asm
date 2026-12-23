; ============================================================================
; Function: sub_FFF686FE
; Address:  0xFFF686FE - 0xFFF6871C (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44681 (sub_FFF44643) [Code_Near_Jump]
; ============================================================================

sub_FFF686FE:
  ; XREF IN: 0xFFF44681(Code_Near_Jump)
  FFF686FE  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF68704  5845              movu.b  [r4], r5
  FFF68706  6611              mov.l   #1, r1
  FFF68708  6145              cmp     #4, r5
  FFF6870A  15                beq.s   loc_FFF6870F  ; XREF OUT: 0xFFF6870F:loc_FFF6870F
  FFF6870B  6135              cmp     #3, r5
  FFF6870D  210E              bne.b   loc_FFF6871B  ; XREF OUT: 0xFFF6871B:loc_FFF6871B
loc_FFF6870F:
  ; XREF IN: 0xFFF6870A(Code_Near_Jump)
  FFF6870F  FB42441C0100      mov.l   #byte_11C44, r4  ; XREF OUT: 0x00011C44:byte_11C44
  FFF68715  F8490102          mov.w   #201h, [r4]
  FFF68719  6601              mov.l   #0, r1
loc_FFF6871B:
  ; XREF IN: 0xFFF6870D(Code_Near_Jump)
  FFF6871B  02                rts
