; ============================================================================
; Function: sub_FFF56DD3
; Address:  0xFFF56DD3 - 0xFFF56E14 (size=65 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF56645 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF56668 (sub_FFF5665B) [Code_Near_Call]
;   <- 0xFFF56815 (sub_FFF5677A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
; ============================================================================

sub_FFF56DD3:
  ; XREF IN: 0xFFF56645(Code_Near_Call), 0xFFF56668(Code_Near_Call), 0xFFF56815(Code_Near_Call)
  FFF56DD3  6E6A              pushm   r6-r10
  FFF56DD5  EF19              mov.l   r1, r9
  FFF56DD7  6607              mov.l   #0, r7
  FFF56DD9  5B2A              movu.b  r2, r10
loc_FFF56DDB:
  ; XREF IN: 0xFFF56E0F(Code_Near_Jump)
  FFF56DDB  6606              mov.l   #0, r6
  FFF56DDD  6608              mov.l   #0, r8
loc_FFF56DDF:
  ; XREF IN: 0xFFF56E09(Code_Near_Jump)
  FFF56DDF  5B77              movu.b  r7, r7
  FFF56DE1  FB32C4420000      mov.l   #byte_42C4, r3  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56DE7  45376E            cmp     6Eh[r3], r7
  FFF56DEA  2B0A              ble.b   loc_FFF56DF4  ; XREF OUT: 0xFFF56DF4:loc_FFF56DF4
  FFF56DEC  7545FF            mov.l   #-1, r5
  FFF56DEF  FE0695            mov.b   r5, [r6, r9]
  FFF56DF2  2E0D              bra.b   loc_FFF56DFF  ; XREF OUT: 0xFFF56DFF:loc_FFF56DFF
loc_FFF56DF4:
  ; XREF IN: 0xFFF56DEA(Code_Near_Jump)
  FFF56DF4  EF71              mov.l   r7, r1
  FFF56DF6  39B8FC            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF56DF9  6101              cmp     #0, r1
  FFF56DFB  1A                bne.s   loc_FFF56E05  ; XREF OUT: 0xFFF56E05:loc_FFF56E05
  FFF56DFC  FE0697            mov.b   r7, [r6, r9]
loc_FFF56DFF:
  ; XREF IN: 0xFFF56DF2(Code_Near_Jump)
  FFF56DFF  6216              add     #1, r6
  FFF56E01  5B66              movu.b  r6, r6
  FFF56E03  EF68              mov.l   r6, r8
loc_FFF56E05:
  ; XREF IN: 0xFFF56DFB(Code_Near_Jump)
  FFF56E05  6217              add     #1, r7
  FFF56E07  6148              cmp     #4, r8
  FFF56E09  29D6              blt.b   loc_FFF56DDF  ; XREF OUT: 0xFFF56DDF:loc_FFF56DDF
  FFF56E0B  5B77              movu.b  r7, r7
  FFF56E0D  47A7              cmp     r10, r7
  FFF56E0F  2BCC              ble.b   loc_FFF56DDB  ; XREF OUT: 0xFFF56DDB:loc_FFF56DDB
  FFF56E11  3F6A05            rtsd    #14h, r6-r10
