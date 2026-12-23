; ============================================================================
; Function: sub_FFF17D5D
; Address:  0xFFF17D5D - 0xFFF17D8D (size=48 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF088AD (sub_FFF0887C) [Code_Near_Call]
;   <- 0xFFF17921 (sub_FFF17882) [Code_Near_Call]
;   <- 0xFFF17BBC (sub_FFF17B95) [Code_Near_Call]
;   <- 0xFFF18000 (sub_FFF17DE2) [Code_Near_Call]
;   <- 0xFFF2900F (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF3F64C (sub_FFF3F546) [Code_Near_Call]
; ============================================================================

sub_FFF17D5D:
  ; XREF IN: 0xFFF088AD(Code_Near_Call), 0xFFF17921(Code_Near_Call), 0xFFF17BBC(Code_Near_Call), 0xFFF18000(Code_Near_Call), 0xFFF2900F(Code_Near_Call), 0xFFF3F64C(Code_Near_Call)
  FFF17D5D  6040              sub     #4, sp
  FFF17D5F  6605              mov.l   #0, r5
  FFF17D61  FB42A0A80000      mov.l   #byte_A8A0, r4  ; XREF OUT: 0x0000A8A0:byte_A8A0
  FFF17D67  C345              mov.b   r5, [r4]
  FFF17D69  FB42A1A80000      mov.l   #byte_A8A1, r4  ; XREF OUT: 0x0000A8A1:byte_A8A1
  FFF17D6F  C345              mov.b   r5, [r4]
  FFF17D71  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17D77  C050              mov.b   [r5], 4+var_4[sp]
  FFF17D79  FB42A2A80000      mov.l   #byte_A8A2, r4  ; XREF OUT: 0x0000A8A2:byte_A8A2
  FFF17D7F  F84440            mov.b   #40h, [r4] ; '@'
  FFF17D82  F407              btst    #7, [sp].b
  FFF17D84  17                beq.s   loc_FFF17D8B  ; XREF OUT: 0xFFF17D8B:loc_FFF17D8B
  FFF17D85  F00F              bclr    #7, [sp].b
  FFF17D87  F00E              bclr    #6, [sp].b
  FFF17D89  C005              mov.b   4+var_4[sp], [r5]
loc_FFF17D8B:
  ; XREF IN: 0xFFF17D84(Code_Near_Jump)
  FFF17D8B  6701              rtsd    #1
