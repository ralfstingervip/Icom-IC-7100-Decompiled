; ============================================================================
; Function: sub_FFF59139
; Address:  0xFFF59139 - 0xFFF591D5 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50EF1 (sub_FFF50ED5) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57A26 (sub_FFF57A26) [Code_Near_Call]
;   -> 0xFFF5739C (sub_FFF5739C) [Code_Near_Call]
;   -> 0xFFF576AD (sub_FFF576AD) [Code_Near_Call]
; ============================================================================

sub_FFF59139:
  ; XREF IN: 0xFFF50EF1(Code_Near_Call)
  FFF59139  6E6A              pushm   r6-r10
  FFF5913B  5F19              movu.w  r1, r9
  FFF5913D  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF59143  FDC195            shll    #1, r9, r5
  FFF59146  4B54              add     r5, r4
  FFF59148  5D4A01            movu.w  2[r4], r10
  FFF5914B  5F28              movu.w  r2, r8
  FFF5914D  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF59153  06E00548          min     [r4].uw, r8
  FFF59157  5F88              movu.w  r8, r8
  FFF59159  4789              cmp     r8, r9
  FFF5915B  1D                bne.s   loc_FFF59160  ; XREF OUT: 0xFFF59160:loc_FFF59160
  FFF5915C  EF96              mov.l   r9, r6
  FFF5915E  2E62              bra.b   loc_FFF591C0  ; XREF OUT: 0xFFF591C0:loc_FFF591C0
loc_FFF59160:
  ; XREF IN: 0xFFF5915B(Code_Near_Jump)
  FFF59160  FB7299C70000      mov.l   #byte_C799, r7  ; XREF OUT: 0x0000C799:byte_C799
  FFF59166  4798              cmp     r9, r8
  FFF59168  282D              bge.b   loc_FFF59195  ; XREF OUT: 0xFFF59195:loc_FFF59195
  FFF5916A  FDC185            shll    #1, r8, r5
  FFF5916D  4B57              add     r5, r7
  FFF5916F  717F02            add     #2, r7, r15
  FFF59172  FF0389            sub     r8, r9, r3
  FFF59175  6C13              shll    #1, r3
  FFF59177  477F              cmp     r7, r15
  FFF59179  2A0A              bgt.b   loc_FFF59183  ; XREF OUT: 0xFFF59183:loc_FFF59183
  FFF5917B  EFF1              mov.l   r15, r1
  FFF5917D  EF72              mov.l   r7, r2
  FFF5917F  7F8F              smovf
  FFF59181  2E0E              bra.b   loc_FFF5918F  ; XREF OUT: 0xFFF5918F:loc_FFF5918F
loc_FFF59183:
  ; XREF IN: 0xFFF59179(Code_Near_Jump)
  FFF59183  FF21F3            add     r15, r3, r1
  FFF59186  FF2273            add     r7, r3, r2
  FFF59189  6011              sub     #1, r1
  FFF5918B  6012              sub     #1, r2
  FFF5918D  7F8B              smovb
loc_FFF5918F:
  ; XREF IN: 0xFFF59181(Code_Near_Jump)
  FFF5918F  EF86              mov.l   r8, r6
  FFF59191  D37A              mov.w   r10, [r7]
  FFF59193  2E2D              bra.b   loc_FFF591C0  ; XREF OUT: 0xFFF591C0:loc_FFF591C0
loc_FFF59195:
  ; XREF IN: 0xFFF59168(Code_Near_Jump)
  FFF59195  FDC191            shll    #1, r9, r1
  FFF59198  4B71              add     r7, r1
  FFF5919A  FF0398            sub     r9, r8, r3
  FFF5919D  711402            add     #2, r1, r4
  FFF591A0  6013              sub     #1, r3
  FFF591A2  6C13              shll    #1, r3
  FFF591A4  4741              cmp     r4, r1
  FFF591A6  2A08              bgt.b   loc_FFF591AE  ; XREF OUT: 0xFFF591AE:loc_FFF591AE
  FFF591A8  EF42              mov.l   r4, r2
  FFF591AA  7F8F              smovf
  FFF591AC  2E0D              bra.b   loc_FFF591B9  ; XREF OUT: 0xFFF591B9:loc_FFF591B9
loc_FFF591AE:
  ; XREF IN: 0xFFF591A6(Code_Near_Jump)
  FFF591AE  4B31              add     r3, r1
  FFF591B0  FF2243            add     r4, r3, r2
  FFF591B3  6011              sub     #1, r1
  FFF591B5  6012              sub     #1, r2
  FFF591B7  7F8B              smovb
loc_FFF591B9:
  ; XREF IN: 0xFFF591AC(Code_Near_Jump)
  FFF591B9  6018              sub     #1, r8
  FFF591BB  5F86              movu.w  r8, r6
  FFF591BD  FE167A            mov.w   r10, [r6, r7]
loc_FFF591C0:
  ; XREF IN: 0xFFF5915E(Code_Near_Jump), 0xFFF59193(Code_Near_Jump)
  FFF591C0  EF91              mov.l   r9, r1
  FFF591C2  5F62              movu.w  r6, r2
  FFF591C4  0562E8FF          bsr.a   sub_FFF57A26  ; XREF OUT: 0xFFF57A26:sub_FFF57A26
  FFF591C8  05D4E1FF          bsr.a   sub_FFF5739C  ; XREF OUT: 0xFFF5739C:sub_FFF5739C
  FFF591CC  05E1E4FF          bsr.a   sub_FFF576AD  ; XREF OUT: 0xFFF576AD:sub_FFF576AD
  FFF591D0  5F61              movu.w  r6, r1
  FFF591D2  3F6A05            rtsd    #14h, r6-r10
