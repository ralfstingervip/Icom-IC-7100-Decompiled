; ============================================================================
; Function: sub_FFF1825F
; Address:  0xFFF1825F - 0xFFF182B7 (size=88 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18256 (sub_FFF1811E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1825F:
  ; XREF IN: 0xFFF18256(Code_Near_Call)
  FFF1825F  FBF2D82C0000      mov.l   #byte_2CD8, r15  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF18265  F9F40100          mov.b   #0, 1[r15]
  FFF18269  FB2200A90000      mov.l   #byte_A900, r2  ; XREF OUT: 0x0000A900:byte_A900
  FFF1826F  FB1299A90000      mov.l   #byte_A999, r1  ; XREF OUT: 0x0000A999:byte_A999
  FFF18275  754397            mov.l   #-69h, r3
  FFF18278  05833306          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1827C  6101              cmp     #0, r1
  FFF1827E  2038              beq.b   loc_FFF182B6  ; XREF OUT: 0xFFF182B6:loc_FFF182B6
  FFF18280  FB4230AA0000      mov.l   #byte_AA30, r4  ; XREF OUT: 0x0000AA30:byte_AA30
  FFF18286  5C45              movu.w  [r4], r5
  FFF18288  6215              add     #1, r5
  FFF1828A  D345              mov.w   r5, [r4]
  FFF1828C  5F55              movu.w  r5, r5
  FFF1828E  6105              cmp     #0, r5
  FFF18290  2117              bne.b   loc_FFF182A7  ; XREF OUT: 0xFFF182A7:loc_FFF182A7
  FFF18292  FB42FFA80000      mov.l   #byte_A8FF, r4  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF18298  5845              movu.b  [r4], r5
  FFF1829A  6215              add     #1, r5
  FFF1829C  C345              mov.b   r5, [r4]
  FFF1829E  5B55              movu.b  r5, r5
  FFF182A0  6185              cmp     #8, r5
  FFF182A2  2905              blt.b   loc_FFF182A7  ; XREF OUT: 0xFFF182A7:loc_FFF182A7
  FFF182A4  F84400            mov.b   #0, [r4]
loc_FFF182A7:
  ; XREF IN: 0xFFF18290(Code_Near_Jump), 0xFFF182A2(Code_Near_Jump)
  FFF182A7  FBF2D82C0000      mov.l   #byte_2CD8, r15  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF182AD  F9FA019900        mov.l   #99h, 4[r15]
  FFF182B2  F9F40201          mov.b   #1, 2[r15]
loc_FFF182B6:
  ; XREF IN: 0xFFF1827E(Code_Near_Jump)
  FFF182B6  02                rts
