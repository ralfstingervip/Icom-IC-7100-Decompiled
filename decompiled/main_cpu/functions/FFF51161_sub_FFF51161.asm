; ============================================================================
; Function: sub_FFF51161
; Address:  0xFFF51161 - 0xFFF511AB (size=74 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF50960 (sub_FFF50960) [Code_Near_Call]
; ============================================================================

sub_FFF51161:
  ; XREF IN: 0xFFF5113B(Data_Offset)
  FFF51161  6E68              pushm   r6-r8
  FFF51163  EF27              mov.l   r2, r7
  FFF51165  6602              mov.l   #0, r2
  FFF51167  EF16              mov.l   r1, r6
  FFF51169  FB82C40C0000      mov.l   #byte_CC4, r8  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5116F  EF21              mov.l   r2, r1
  FFF51171  588F              movu.b  [r8], r15
  FFF51173  6643              mov.l   #4, r3
  FFF51175  FB42680D0000      mov.l   #byte_D68, r4  ; XREF OUT: 0x00000D68:byte_D68
loc_FFF5117B:
  ; XREF IN: 0xFFF51187(Code_Near_Jump)
  FFF5117B  06C44F            cmp     [r4].uw, r15
  FFF5117E  1B                bne.s   loc_FFF51181  ; XREF OUT: 0xFFF51181:loc_FFF51181
  FFF5117F  EF12              mov.l   r1, r2
loc_FFF51181:
  ; XREF IN: 0xFFF5117E(Code_Near_Jump)
  FFF51181  6211              add     #1, r1
  FFF51183  6224              add     #2, r4
  FFF51185  6013              sub     #1, r3
  FFF51187  21F4              bne.b   loc_FFF5117B  ; XREF OUT: 0xFFF5117B:loc_FFF5117B
  FFF51189  5B22              movu.b  r2, r2
  FFF5118B  FB12D40C0000      mov.l   #byte_CD4, r1  ; XREF OUT: 0x00000CD4:byte_CD4
  FFF51191  6C42              shll    #4, r2
  FFF51193  4B21              add     r2, r1
  FFF51195  754310            mov.l   #10h, r3
  FFF51198  EF62              mov.l   r6, r2
  FFF5119A  7F8F              smovf
  FFF5119C  EF61              mov.l   r6, r1
  FFF5119E  5882              movu.b  [r8], r2
  FFF511A0  39C0F7            bsr.w   sub_FFF50960  ; XREF OUT: 0xFFF50960:sub_FFF50960
  FFF511A3  F87404            mov.b   #4, [r7]
  FFF511A6  6611              mov.l   #1, r1
  FFF511A8  3F6803            rtsd    #0Ch, r6-r8
