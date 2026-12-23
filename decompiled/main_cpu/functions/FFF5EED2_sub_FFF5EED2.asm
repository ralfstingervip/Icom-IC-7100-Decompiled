; ============================================================================
; Function: sub_FFF5EED2
; Address:  0xFFF5EED2 - 0xFFF5EF90 (size=190 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F746 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF614EE (sub_FFF614EE) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5E772 (sub_FFF5E772) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF5EED2:
  ; XREF IN: 0xFFF5F746(Code_Near_Call)
  FFF5EED2  6E67              pushm   r6-r7
  FFF5EED4  7100C8            add     #-38h, sp, sp
  FFF5EED7  EF01              mov.l   sp, r1
  FFF5EED9  3921DF            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5EEDC  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5EEE2  E44003            mov.l   [r4], 38h+var_2C[sp]
  FFF5EEE5  FB623B160100      mov.l   #byte_1163B, r6  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5EEEB  EF02              mov.l   sp, r2
  FFF5EEED  EF61              mov.l   r6, r1
  FFF5EEEF  39FF25            bsr.w   sub_FFF614EE  ; XREF OUT: 0xFFF614EE:sub_FFF614EE
  FFF5EEF2  754246            mov.l   #46h, r2 ; 'F'
  FFF5EEF5  3969E0            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5EEF8  6101              cmp     #0, r1
  FFF5EEFA  3B9300            bne.w   loc_FFF5EF8D  ; XREF OUT: 0xFFF5EF8D:loc_FFF5EF8D
  FFF5EEFD  FB4288160100      mov.l   #byte_11688, r4  ; XREF OUT: 0x00011688:byte_11688
  FFF5EF03  5845              movu.b  [r4], r5
  FFF5EF05  6115              cmp     #1, r5
  FFF5EF07  17                beq.s   loc_FFF5EF0E  ; XREF OUT: 0xFFF5EF0E:loc_FFF5EF0E
  FFF5EF08  6125              cmp     #2, r5
  FFF5EF0A  200F              beq.b   loc_FFF5EF19  ; XREF OUT: 0xFFF5EF19:loc_FFF5EF19
  FFF5EF0C  2E18              bra.b   loc_FFF5EF24  ; XREF OUT: 0xFFF5EF24:loc_FFF5EF24
loc_FFF5EF0E:
  ; XREF IN: 0xFFF5EF07(Code_Near_Jump)
  FFF5EF0E  FB5209160100      mov.l   #byte_11609, r5  ; XREF OUT: 0x00011609:byte_11609
  FFF5EF14  F85400            mov.b   #0, [r5]
  FFF5EF17  2E4E              bra.b   loc_FFF5EF65  ; XREF OUT: 0xFFF5EF65:loc_FFF5EF65
loc_FFF5EF19:
  ; XREF IN: 0xFFF5EF0A(Code_Near_Jump)
  FFF5EF19  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5EF1F  F84401            mov.b   #1, [r4]
  FFF5EF22  2E43              bra.b   loc_FFF5EF65  ; XREF OUT: 0xFFF5EF65:loc_FFF5EF65
loc_FFF5EF24:
  ; XREF IN: 0xFFF5EF0C(Code_Near_Jump)
  FFF5EF24  6607              mov.l   #0, r7
loc_FFF5EF26:
  ; XREF IN: 0xFFF5EF63(Code_Near_Jump)
  FFF5EF26  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF5EF2C  FDC575            shll    #5, r7, r5
  FFF5EF2F  4B51              add     r5, r1
  FFF5EF31  754320            mov.l   #20h, r3 ; ' '
  FFF5EF34  EF62              mov.l   r6, r2
  FFF5EF36  05C5C601          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5EF3A  6101              cmp     #0, r1
  FFF5EF3C  2121              bne.b   loc_FFF5EF5D  ; XREF OUT: 0xFFF5EF5D:loc_FFF5EF5D
  FFF5EF3E  EF75              mov.l   r7, r5
  FFF5EF40  FB62A8170000      mov.l   #byte_17A8, r6  ; XREF OUT: 0x000017A8:byte_17A8
  FFF5EF46  751518            mul     #18h, r5
  FFF5EF49  4B56              add     r5, r6
  FFF5EF4B  F86400            mov.b   #0, [r6]
  FFF5EF4E  716101            add     #1, r6, r1
  FFF5EF51  754310            mov.l   #10h, r3
  FFF5EF54  754220            mov.l   #20h, r2 ; ' '
  FFF5EF57  7F88              sstr.b
  FFF5EF59  3CE200            mov.b   #0, 12h[r6]
  FFF5EF5C  09                bra.s   loc_FFF5EF65  ; XREF OUT: 0xFFF5EF65:loc_FFF5EF65
loc_FFF5EF5D:
  ; XREF IN: 0xFFF5EF3C(Code_Near_Jump)
  FFF5EF5D  6217              add     #1, r7
  FFF5EF5F  5B77              movu.b  r7, r7
  FFF5EF61  6147              cmp     #4, r7
  FFF5EF63  23C3              bltu.b  loc_FFF5EF26  ; XREF OUT: 0xFFF5EF26:loc_FFF5EF26
loc_FFF5EF65:
  ; XREF IN: 0xFFF5EF17(Code_Near_Jump), 0xFFF5EF22(Code_Near_Jump), 0xFFF5EF5C(Code_Near_Jump)
  FFF5EF65  390DF8            bsr.w   sub_FFF5E772  ; XREF OUT: 0xFFF5E772:sub_FFF5E772
  FFF5EF68  6614              mov.l   #1, r4
  FFF5EF6A  FB321D160100      mov.l   #byte_1161D, r3  ; XREF OUT: 0x0001161D:byte_1161D
  FFF5EF70  C334              mov.b   r4, [r3]
  FFF5EF72  FB321E160100      mov.l   #byte_1161E, r3  ; XREF OUT: 0x0001161E:byte_1161E
  FFF5EF78  C334              mov.b   r4, [r3]
  FFF5EF7A  FB321F160100      mov.l   #byte_1161F, r3  ; XREF OUT: 0x0001161F:byte_1161F
  FFF5EF80  C334              mov.b   r4, [r3]
  FFF5EF82  FB3220160100      mov.l   #byte_11620, r3  ; XREF OUT: 0x00011620:byte_11620
  FFF5EF88  C334              mov.b   r4, [r3]
  FFF5EF8A  3F6710            rtsd    #40h, r6-r7 ; '@'
loc_FFF5EF8D:
  ; XREF IN: 0xFFF5EEFA(Code_Near_Jump)
  FFF5EF8D  3F6710            rtsd    #40h, r6-r7
