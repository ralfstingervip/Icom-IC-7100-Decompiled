; ============================================================================
; Function: sub_FFF497E4
; Address:  0xFFF497E4 - 0xFFF498AF (size=203 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46192 (sub_FFF46159) [Code_Near_Call]
; ============================================================================

sub_FFF497E4:
  ; XREF IN: 0xFFF46192(Code_Near_Call)
  FFF497E4  7EA6              push.l  r6
  FFF497E6  FB62A5E10000      mov.l   #byte_E1A5, r6  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF497EC  F465              btst    #5, [r6].b
  FFF497EE  2055              beq.b   loc_FFF49843  ; XREF OUT: 0xFFF49843:loc_FFF49843
  FFF497F0  FB52D2E90000      mov.l   #byte_E9D2, r5  ; XREF OUT: 0x0000E9D2:byte_E9D2
  FFF497F6  5855              movu.b  [r5], r5
  FFF497F8  6105              cmp     #0, r5
  FFF497FA  2149              bne.b   loc_FFF49843  ; XREF OUT: 0xFFF49843:loc_FFF49843
  FFF497FC  FB1201DD0000      mov.l   #byte_DD01, r1  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF49802  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF49808  754313            mov.l   #13h, r3
  FFF4980B  7F8F              smovf
  FFF4980D  FB123AE20000      mov.l   #byte_E23A, r1  ; XREF OUT: 0x0000E23A:byte_E23A
  FFF49813  6693              mov.l   #9, r3
  FFF49815  754220            mov.l   #20h, r2 ; ' '
  FFF49818  7F88              sstr.b
  FFF4981A  FB1243E20000      mov.l   #byte_E243, r1  ; XREF OUT: 0x0000E243:byte_E243
  FFF49820  66A3              mov.l   #0Ah, r3
  FFF49822  754220            mov.l   #20h, r2 ; ' '
  FFF49825  7F88              sstr.b
  FFF49827  FB32100B0000      mov.l   #byte_B10, r3  ; XREF OUT: 0x00000B10:byte_B10
  FFF4982D  FB52AE390000      mov.l   #byte_39AE, r5  ; XREF OUT: 0x000039AE:byte_39AE
  FFF49833  F93607FF          mov.l   #-1, 1Ch[r3]
  FFF49837  F93608FF          mov.l   #-1, 20h[r3]
  FFF4983B  F83501            mov.w   #1, [r3]
  FFF4983E  F15E12            bclr    #6, 12h[r5].b
  FFF49841  F06D              bclr    #5, [r6].b
loc_FFF49843:
  ; XREF IN: 0xFFF497EE(Code_Near_Jump), 0xFFF497FA(Code_Near_Jump)
  FFF49843  F462              btst    #2, [r6].b
  FFF49845  2033              beq.b   loc_FFF49878  ; XREF OUT: 0xFFF49878:loc_FFF49878
  FFF49847  FB52D3E90000      mov.l   #byte_E9D3, r5  ; XREF OUT: 0x0000E9D3:byte_E9D3
  FFF4984D  5855              movu.b  [r5], r5
  FFF4984F  6105              cmp     #0, r5
  FFF49851  2127              bne.b   loc_FFF49878  ; XREF OUT: 0xFFF49878:loc_FFF49878
  FFF49853  FB12140B0000      mov.l   #byte_B14, r1  ; XREF OUT: 0x00000B14:byte_B14
  FFF49859  6663              mov.l   #6, r3
  FFF4985B  754220            mov.l   #20h, r2 ; ' '
  FFF4985E  7F88              sstr.b
  FFF49860  FB121A0B0000      mov.l   #byte_B1A, r1  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF49866  6663              mov.l   #6, r3
  FFF49868  754220            mov.l   #20h, r2 ; ' '
  FFF4986B  7F88              sstr.b
  FFF4986D  FB32100B0000      mov.l   #byte_B10, r3  ; XREF OUT: 0x00000B10:byte_B10
  FFF49873  3C3101            mov.b   #1, 1[r3]
  FFF49876  F06A              bclr    #2, [r6].b
loc_FFF49878:
  ; XREF IN: 0xFFF49845(Code_Near_Jump), 0xFFF49851(Code_Near_Jump)
  FFF49878  F467              btst    #7, [r6].b
  FFF4987A  2032              beq.b   loc_FFF498AC  ; XREF OUT: 0xFFF498AC:loc_FFF498AC
  FFF4987C  FB52D5E90000      mov.l   #byte_E9D5, r5  ; XREF OUT: 0x0000E9D5:byte_E9D5
  FFF49882  5855              movu.b  [r5], r5
  FFF49884  6105              cmp     #0, r5
  FFF49886  2126              bne.b   loc_FFF498AC  ; XREF OUT: 0xFFF498AC:loc_FFF498AC
  FFF49888  FB120FE20000      mov.l   #byte_E20F, r1  ; XREF OUT: 0x0000E20F:byte_E20F
  FFF4988E  66C3              mov.l   #0Ch, r3
  FFF49890  6602              mov.l   #0, r2
  FFF49892  7F88              sstr.b
  FFF49894  FB12D4380000      mov.l   #byte_38D4, r1  ; XREF OUT: 0x000038D4:byte_38D4
  FFF4989A  7543D8            mov.l   #-28h, r3
  FFF4989D  6602              mov.l   #0, r2
  FFF4989F  7F88              sstr.b
  FFF498A1  FB420EE20000      mov.l   #byte_E20E, r4  ; XREF OUT: 0x0000E20E:byte_E20E
  FFF498A7  F84401            mov.b   #1, [r4]
  FFF498AA  F06F              bclr    #7, [r6].b
loc_FFF498AC:
  ; XREF IN: 0xFFF4987A(Code_Near_Jump), 0xFFF49886(Code_Near_Jump)
  FFF498AC  3F6601            rtsd    #4, r6-r6
