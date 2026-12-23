; ============================================================================
; Function: sub_FFF58C9A
; Address:  0xFFF58C9A - 0xFFF58CD1 (size=55 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1F645 (sub_FFF1F60A) [Code_Near_Call]
;   <- 0xFFF4CC6D (sub_FFF4CC5A) [Code_Near_Call]
;   <- 0xFFF50F35 (sub_FFF50F09) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF57811 (sub_FFF57811) [Code_Near_Call]
; ============================================================================

sub_FFF58C9A:
  ; XREF IN: 0xFFF1F645(Code_Near_Call), 0xFFF4CC6D(Code_Near_Call), 0xFFF50F35(Code_Near_Call)
  FFF58C9A  6E67              pushm   r6-r7
  FFF58C9C  5F26              movu.w  r2, r6
  FFF58C9E  FB326C430000      mov.l   #byte_436C, r3  ; XREF OUT: 0x0000436C:byte_436C
  FFF58CA4  5B17              movu.b  r1, r7
  FFF58CA6  06C436            cmp     [r3].uw, r6
  FFF58CA9  2825              bge.b   loc_FFF58CCE  ; XREF OUT: 0xFFF58CCE:loc_FFF58CCE
  FFF58CAB  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58CB1  FDC164            shll    #1, r6, r4
  FFF58CB4  4B45              add     r4, r5
  FFF58CB6  B85A              movu.w  2[r5], r2
  FFF58CB8  EF73              mov.l   r7, r3
  FFF58CBA  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF58CC0  05E01DFC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF58CC4  EF73              mov.l   r7, r3
  FFF58CC6  EF62              mov.l   r6, r2
  FFF58CC8  EF61              mov.l   r6, r1
  FFF58CCA  0547EBFF          bsr.a   sub_FFF57811  ; XREF OUT: 0xFFF57811:sub_FFF57811
loc_FFF58CCE:
  ; XREF IN: 0xFFF58CA9(Code_Near_Jump)
  FFF58CCE  3F6702            rtsd    #8, r6-r7
