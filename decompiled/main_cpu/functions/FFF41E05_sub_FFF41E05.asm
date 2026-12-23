; ============================================================================
; Function: sub_FFF41E05
; Address:  0xFFF41E05 - 0xFFF41E6D (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41CE5 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF41DD8 (sub_FFF41DD8) [Code_Near_Call]
; ============================================================================

sub_FFF41E05:
  ; XREF IN: 0xFFF41CE5(Code_Near_Call)
  FFF41E05  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41E0B  F455              btst    #5, [r5].b
  FFF41E0D  202F              beq.b   loc_FFF41E3C  ; XREF OUT: 0xFFF41E3C:loc_FFF41E3C
  FFF41E0F  39C9FF            bsr.w   sub_FFF41DD8  ; XREF OUT: 0xFFF41DD8:sub_FFF41DD8
  FFF41E12  6101              cmp     #0, r1
  FFF41E14  2028              beq.b   loc_FFF41E3C  ; XREF OUT: 0xFFF41E3C:loc_FFF41E3C
  FFF41E16  FB5286DA0000      mov.l   #byte_DA86, r5  ; XREF OUT: 0x0000DA86:byte_DA86
  FFF41E1C  F457              btst    #7, [r5].b
  FFF41E1E  FCDB42            scgeu.l r4
  FFF41E21  FB1243DA0000      mov.l   #byte_DA43, r1  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF41E27  EF53              mov.l   r5, r3
  FFF41E29  EF42              mov.l   r4, r2
  FFF41E2B  EF45              mov.l   r4, r5
  FFF41E2D  B39C              movu.b  0Fh[r1], r4
  FFF41E2F  61F4              cmp     #0Fh, r4
  FFF41E31  2325              bltu.b  loc_FFF41E56  ; XREF OUT: 0xFFF41E56:loc_FFF41E56
  FFF41E33  3C1F00            mov.b   #0, 0Fh[r1]
  FFF41E36  FD74D501          xor     #1, r5
  FFF41E3A  2E1C              bra.b   loc_FFF41E56  ; XREF OUT: 0xFFF41E56:loc_FFF41E56
loc_FFF41E3C:
  ; XREF IN: 0xFFF41E0D(Code_Near_Jump), 0xFFF41E14(Code_Near_Jump)
  FFF41E3C  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF41E42  FB4286DA0000      mov.l   #byte_DA86, r4  ; XREF OUT: 0x0000DA86:byte_DA86
  FFF41E48  3C5F00            mov.b   #0, 0Fh[r5]
  FFF41E4B  6605              mov.l   #0, r5
  FFF41E4D  EF43              mov.l   r4, r3
  FFF41E4F  F447              btst    #7, [r4].b
  FFF41E51  FCDB42            scgeu.l r4
  FFF41E54  EF42              mov.l   r4, r2
loc_FFF41E56:
  ; XREF IN: 0xFFF41E31(Code_Near_Jump), 0xFFF41E3A(Code_Near_Jump)
  FFF41E56  5B55              movu.b  r5, r5
  FFF41E58  5B22              movu.b  r2, r2
  FFF41E5A  FC3725            xor     r2, r5
  FFF41E5D  200F              beq.b   loc_FFF41E6C  ; XREF OUT: 0xFFF41E6C:loc_FFF41E6C
  FFF41E5F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF41E65  F055              bset    #5, [r5].b
  FFF41E67  7C02              btst    #0, r2
  FFF41E69  FCFC33            bmltu   #7, [r3].b
loc_FFF41E6C:
  ; XREF IN: 0xFFF41E5D(Code_Near_Jump)
  FFF41E6C  02                rts
