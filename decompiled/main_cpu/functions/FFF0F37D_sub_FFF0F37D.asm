; ============================================================================
; Function: sub_FFF0F37D
; Address:  0xFFF0F37D - 0xFFF0F3E5 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C03B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B2D9 (sub_FFF1B2D9) [Code_Near_Call]
;   -> 0xFFF1B2D1 (sub_FFF1B2D1) [Code_Near_Call]
; ============================================================================

sub_FFF0F37D:
  ; XREF IN: 0xFFF1C03B(Code_Near_Call)
  FFF0F37D  6040              sub     #4, sp
  FFF0F37F  FB42588D0000      mov.l   #byte_8D58, r4  ; XREF OUT: 0x00008D58:byte_8D58
  FFF0F385  F04F              bclr    #7, [r4].b
  FFF0F387  7FB8              clrpsw  i
loc_FFF0F389:
  ; XREF IN: 0xFFF0F38E(Code_Near_Jump)
  FFF0F389  FD6A05            mvfc    psw, r5
  FFF0F38C  7D05              btst    #10h, r5
  FFF0F38E  21FB              bne.b   loc_FFF0F389  ; XREF OUT: 0xFFF0F389:loc_FFF0F389
  FFF0F390  FB12BFB50000      mov.l   #byte_B5BF, r1  ; XREF OUT: 0x0000B5BF:byte_B5BF
  FFF0F396  0543BF00          bsr.a   sub_FFF1B2D9  ; XREF OUT: 0xFFF1B2D9:sub_FFF1B2D9
  FFF0F39A  D301              mov.w   r1, 4+var_4[sp]
  FFF0F39C  7FA8              setpsw  i
  FFF0F39E  5C02              movu.w  4+var_4[sp], r2
  FFF0F3A0  FB12E7B10000      mov.l   #byte_B1E7, r1  ; XREF OUT: 0x0000B1E7:byte_B1E7
  FFF0F3A6  052BBF00          bsr.a   sub_FFF1B2D1  ; XREF OUT: 0xFFF1B2D1:sub_FFF1B2D1
  FFF0F3AA  FB22C2B50000      mov.l   #byte_B5C2, r2  ; XREF OUT: 0x0000B5C2:byte_B5C2
  FFF0F3B0  5824              movu.b  [r2], r4
  FFF0F3B2  FB32EAB10000      mov.l   #byte_B1EA, r3  ; XREF OUT: 0x0000B1EA:byte_B1EA
  FFF0F3B8  C334              mov.b   r4, [r3]
  FFF0F3BA  FB42588D0000      mov.l   #byte_8D58, r4  ; XREF OUT: 0x00008D58:byte_8D58
  FFF0F3C0  F04E              bclr    #6, [r4].b
  FFF0F3C2  F04D              bclr    #5, [r4].b
  FFF0F3C4  FB425F8D0000      mov.l   #byte_8D5F, r4  ; XREF OUT: 0x00008D5F:byte_8D5F
  FFF0F3CA  F84414            mov.b   #14h, [r4]
  FFF0F3CD  6605              mov.l   #0, r5
  FFF0F3CF  FB42342C0000      mov.l   #byte_2C34, r4  ; XREF OUT: 0x00002C34:byte_2C34
  FFF0F3D5  C5230101          mov.b   1[r2], 1[r3]
  FFF0F3D9  D345              mov.w   r5, [r4]
  FFF0F3DB  FB42608D0000      mov.l   #byte_8D60, r4  ; XREF OUT: 0x00008D60:byte_8D60
  FFF0F3E1  C345              mov.b   r5, [r4]
  FFF0F3E3  6701              rtsd    #1
