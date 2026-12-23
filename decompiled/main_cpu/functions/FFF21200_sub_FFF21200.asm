; ============================================================================
; Function: sub_FFF21200
; Address:  0xFFF21200 - 0xFFF21231 (size=49 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21200:
  ; XREF IN: 0xFFF7F284(Data_Offset)
  FFF21200  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF21206  F84403            mov.b   #3, [r4]
  FFF21209  754264            mov.l   #64h, r2 ; 'd'
  FFF2120C  6651              mov.l   #5, r1
  FFF2120E  05D13C00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF21212  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF21218  5845              movu.b  [r4], r5
  FFF2121A  755530            cmp     #30h, r5 ; '0'
  FFF2121D  2111              bne.b   loc_FFF2122E  ; XREF OUT: 0xFFF2122E:loc_FFF2122E
  FFF2121F  6602              mov.l   #0, r2
  FFF21221  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF21227  6614              mov.l   #1, r4
  FFF21229  EF23              mov.l   r2, r3
  FFF2122B  3925DA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF2122E:
  ; XREF IN: 0xFFF2121D(Code_Near_Jump)
  FFF2122E  6621              mov.l   #2, r1
  FFF21230  02                rts
