; ============================================================================
; Function: sub_FFF58405
; Address:  0xFFF58405 - 0xFFF5842A (size=57 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF584B8 (sub_FFF5842A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF58405..0xFFF5842A ---
sub_FFF58405:
  ; XREF IN: 0xFFF584B8(Code_Near_Call)
  FFF58405  6E6A              pushm   r6-r10
  FFF58407  EF28              mov.l   r2, r8
  FFF58409  EF17              mov.l   r1, r7
  FFF5840B  EF3A              mov.l   r3, r10
  FFF5840D  EF49              mov.l   r4, r9
  FFF5840F  398AF8            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF58412  EF16              mov.l   r1, r6
  FFF58414  C317              mov.b   r7, [r1]
  FFF58416  EF82              mov.l   r8, r2
  FFF58418  6241              add     #4, r1
  FFF5841A  754318            mov.l   #18h, r3
  FFF5841D  7F8F              smovf
  FFF5841F  C76A1C            mov.b   r10, 1Ch[r6]
  FFF58422  C7691D            mov.b   r9, 1Dh[r6]
  FFF58425  6F6A              popm    r6-r10
  FFF58427  388DF8            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
