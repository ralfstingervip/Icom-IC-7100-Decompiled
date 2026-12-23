; ============================================================================
; Function: sub_FFF0B771
; Address:  0xFFF0B771 - 0xFFF0B7BF (size=78 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
; ============================================================================

sub_FFF0B771:
  ; XREF IN: 0xFFF7DCC8(Data_Offset)
  FFF0B771  6E67              pushm   r6-r7
  FFF0B773  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B779  EF16              mov.l   r1, r6
  FFF0B77B  B0C9              movu.b  3[r4], r1
  FFF0B77D  FB72C0C10000      mov.l   #byte_C1C0, r7  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF0B783  05D5F100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF0B787  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B78D  6011              sub     #1, r1
  FFF0B78F  B0CD              movu.b  3[r4], r5
  FFF0B791  6C31              shll    #3, r1
  FFF0B793  4B17              add     r1, r7
  FFF0B795  FD2065            mov.b   r5, [r6+]
  FFF0B798  EC72              mov.l   [r7], r2
  FFF0B79A  6102              cmp     #0, r2
  FFF0B79C  2018              beq.b   loc_FFF0B7B4  ; XREF OUT: 0xFFF0B7B4:loc_FFF0B7B4
  FFF0B79E  6613              mov.l   #1, r3
  FFF0B7A0  EF61              mov.l   r6, r1
  FFF0B7A2  390DF2            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0B7A5  F8142D            mov.b   #2Dh, [r1] ; '-'
  FFF0B7A8  A87A              mov.l   4[r7], r2
  FFF0B7AA  6211              add     #1, r1
  FFF0B7AC  6613              mov.l   #1, r3
  FFF0B7AE  3901F2            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0B7B1  EF16              mov.l   r1, r6
  FFF0B7B3  0F                bra.s   loc_FFF0B7BA  ; XREF OUT: 0xFFF0B7BA:loc_FFF0B7BA
loc_FFF0B7B4:
  ; XREF IN: 0xFFF0B79C(Code_Near_Jump)
  FFF0B7B4  7545FF            mov.l   #-1, r5
  FFF0B7B7  FD2065            mov.b   r5, [r6+]
loc_FFF0B7BA:
  ; XREF IN: 0xFFF0B7B3(Code_Near_Jump)
  FFF0B7BA  EF61              mov.l   r6, r1
  FFF0B7BC  3F6702            rtsd    #8, r6-r7
