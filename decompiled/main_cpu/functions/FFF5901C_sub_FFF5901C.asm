; ============================================================================
; Function: sub_FFF5901C
; Address:  0xFFF5901C - 0xFFF59035 (size=88 bytes, chunks=4)
; Callers (2):
;   <- 0xFFF50BC1 (sub_FFF50BAB) [Code_Near_Call]
;   <- 0xFFF50CBE (sub_FFF50CA6) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5901C..0xFFF59035 ---
sub_FFF5901C:
  ; XREF IN: 0xFFF50BC1(Code_Near_Call), 0xFFF50CBE(Code_Near_Call)
  FFF5901C  6E68              pushm   r6-r8
  FFF5901E  EF18              mov.l   r1, r8
  FFF59020  EF27              mov.l   r2, r7
  FFF59022  EF36              mov.l   r3, r6
  FFF59024  6631              mov.l   #3, r1
  FFF59026  05F3EBFF          bsr.a   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF5902A  EF81              mov.l   r8, r1
  FFF5902C  5F72              movu.w  r7, r2
  FFF5902E  5B63              movu.b  r6, r3
  FFF59030  6F68              popm    r6-r8
  FFF59032  38C907            bra.w   loc_FFF597FB  ; XREF OUT: 0xFFF597FB:loc_FFF597FB
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
; --- Chunk 0xFFF584BE..0xFFF584E1 ---
loc_FFF584BE:
  ; XREF IN: 0xFFF597FF(Code_Near_Jump)
  FFF584BE  6E69              pushm   r6-r9
  FFF584C0  EF18              mov.l   r1, r8
  FFF584C2  EF27              mov.l   r2, r7
  FFF584C4  EF39              mov.l   r3, r9
  FFF584C6  39D3F7            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF584C9  EF16              mov.l   r1, r6
  FFF584CB  F81405            mov.b   #5, [r1]
  FFF584CE  9097              mov.w   r7, 4[r1]
  FFF584D0  6261              add     #6, r1
  FFF584D2  75433F            mov.l   #3Fh, r3 ; '?'
  FFF584D5  EF82              mov.l   r8, r2
  FFF584D7  7F8F              smovf
  FFF584D9  C76945            mov.b   r9, 45h[r6]
  FFF584DC  6F69              popm    r6-r9
  FFF584DE  38D6F7            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF597FB..0xFFF59803 ---
loc_FFF597FB:
  ; XREF IN: 0xFFF59032(Code_Near_Jump)
  FFF597FB  5F22              movu.w  r2, r2
  FFF597FD  5B33              movu.b  r3, r3
  FFF597FF  04BFECFF          bra.a   loc_FFF584BE  ; XREF OUT: 0xFFF584BE:loc_FFF584BE
