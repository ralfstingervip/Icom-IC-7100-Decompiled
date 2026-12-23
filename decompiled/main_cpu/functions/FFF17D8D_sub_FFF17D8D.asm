; ============================================================================
; Function: sub_FFF17D8D
; Address:  0xFFF17D8D - 0xFFF17DE2 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF176A5 (sub_FFF1769D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF17DFC (sub_FFF17DFC) [Code_Near_Call]
;   -> 0xFFF17E1C (sub_FFF17E1C) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF17B95 (sub_FFF17B95) [Code_Near_Call]
; ============================================================================

sub_FFF17D8D:
  ; XREF IN: 0xFFF176A5(Code_Near_Call)
  FFF17D8D  7EA6              push.l  r6
  FFF17D8F  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17D95  F447              btst    #7, [r4].b
  FFF17D97  2048              beq.b   loc_FFF17DDF  ; XREF OUT: 0xFFF17DDF:loc_FFF17DDF
  FFF17D99  396300            bsr.w   sub_FFF17DFC  ; XREF OUT: 0xFFF17DFC:sub_FFF17DFC
  FFF17D9C  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17DA2  F456              btst    #6, [r5].b
  FFF17DA4  17                beq.s   loc_FFF17DAB  ; XREF OUT: 0xFFF17DAB:loc_FFF17DAB
  FFF17DA5  397700            bsr.w   sub_FFF17E1C  ; XREF OUT: 0xFFF17E1C:sub_FFF17E1C
  FFF17DA8  3F6601            rtsd    #4, r6-r6
loc_FFF17DAB:
  ; XREF IN: 0xFFF17DA4(Code_Near_Jump)
  FFF17DAB  F452              btst    #2, [r5].b
  FFF17DAD  2132              bne.b   loc_FFF17DDF  ; XREF OUT: 0xFFF17DDF:loc_FFF17DDF
  FFF17DAF  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF17DB5  5A464B01          movu.b  14Bh[r4], r6
  FFF17DB9  63A6              mul     #0Ah, r6
  FFF17DBB  051BF001          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF17DBF  5F66              movu.w  r6, r6
  FFF17DC1  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF17DC7  6101              cmp     #0, r1
  FFF17DC9  200C              beq.b   loc_FFF17DD5  ; XREF OUT: 0xFFF17DD5:loc_FFF17DD5
  FFF17DCB  06C446            cmp     [r4].uw, r6
  FFF17DCE  2A11              bgt.b   loc_FFF17DDF  ; XREF OUT: 0xFFF17DDF:loc_FFF17DDF
  FFF17DD0  D346              mov.w   r6, [r4]
  FFF17DD2  3F6601            rtsd    #4, r6-r6
loc_FFF17DD5:
  ; XREF IN: 0xFFF17DC9(Code_Near_Jump)
  FFF17DD5  06C446            cmp     [r4].uw, r6
  FFF17DD8  2A07              bgt.b   loc_FFF17DDF  ; XREF OUT: 0xFFF17DDF:loc_FFF17DDF
  FFF17DDA  6601              mov.l   #0, r1
  FFF17DDC  39B9FD            bsr.w   sub_FFF17B95  ; XREF OUT: 0xFFF17B95:sub_FFF17B95
loc_FFF17DDF:
  ; XREF IN: 0xFFF17D97(Code_Near_Jump), 0xFFF17DAD(Code_Near_Jump), 0xFFF17DCE(Code_Near_Jump), 0xFFF17DD8(Code_Near_Jump)
  FFF17DDF  3F6601            rtsd    #4, r6-r6
