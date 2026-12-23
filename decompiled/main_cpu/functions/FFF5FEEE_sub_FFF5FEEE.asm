; ============================================================================
; Function: sub_FFF5FEEE
; Address:  0xFFF5FEEE - 0xFFF5FF2E (size=64 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF79182 (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF5FEEE:
  ; XREF IN: 0xFFF876C4(Data_Offset)
  FFF5FEEE  7100CC            add     #-34h, sp, sp
  FFF5FEF1  AC01              mov.l   34h+arg_8[sp], r1
  FFF5FEF3  EF02              mov.l   sp, r2
  FFF5FEF5  05AB9101          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF5FEF9  AC0A              mov.l   34h+arg_C[sp], r2
  FFF5FEFB  AA2D              mov.l   24h[r2], r5
  FFF5FEFD  7C05              btst    #0, r5
  FFF5FEFF  17                beq.s   loc_FFF5FF06  ; XREF OUT: 0xFFF5FF06:loc_FFF5FF06
  FFF5FF00  F92A040001        mov.l   #100h, 10h[r2]
  FFF5FF05  0E                bra.s   loc_FFF5FF0B  ; XREF OUT: 0xFFF5FF0B:loc_FFF5FF0B
loc_FFF5FF06:
  ; XREF IN: 0xFFF5FEFF(Code_Near_Jump)
  FFF5FF06  F92A048001        mov.l   #180h, 10h[r2]
loc_FFF5FF0B:
  ; XREF IN: 0xFFF5FF05(Code_Near_Jump)
  FFF5FF0B  A9A5              mov.l   18h[r2], r5
  FFF5FF0D  6105              cmp     #0, r5
  FFF5FF0F  1D                bne.s   loc_FFF5FF14  ; XREF OUT: 0xFFF5FF14:loc_FFF5FF14
  FFF5FF10  E5020606          mov.l   34h+var_1C[sp], 18h[r2]
loc_FFF5FF14:
  ; XREF IN: 0xFFF5FF0F(Code_Near_Jump)
  FFF5FF14  A9AD              mov.l   1Ch[r2], r5
  FFF5FF16  6105              cmp     #0, r5
  FFF5FF18  1D                bne.s   loc_FFF5FF1D  ; XREF OUT: 0xFFF5FF1D:loc_FFF5FF1D
  FFF5FF19  E5020707          mov.l   34h+var_18[sp], 1Ch[r2]
loc_FFF5FF1D:
  ; XREF IN: 0xFFF5FF18(Code_Near_Jump)
  FFF5FF1D  AA25              mov.l   20h[r2], r5
  FFF5FF1F  6105              cmp     #0, r5
  FFF5FF21  1D                bne.s   loc_FFF5FF26  ; XREF OUT: 0xFFF5FF26:loc_FFF5FF26
  FFF5FF22  E5020808          mov.l   34h+var_14[sp], 20h[r2]
loc_FFF5FF26:
  ; XREF IN: 0xFFF5FF21(Code_Near_Jump)
  FFF5FF26  AC01              mov.l   34h+arg_8[sp], r1
  FFF5FF28  055A9201          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
  FFF5FF2C  670D              rtsd    #0Dh
