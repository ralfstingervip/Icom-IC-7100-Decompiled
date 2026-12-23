; ============================================================================
; Function: sub_FFF65DE6
; Address:  0xFFF65DE6 - 0xFFF65E6F (size=137 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67016 (sub_FFF66F6B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF65B4A (sub_FFF65B4A) [Code_Near_Call]
;   -> 0xFFF62277 (sub_FFF62277) [Code_Near_Call]
;   -> 0xFFF621A7 (sub_FFF621A7) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF65DE6:
  ; XREF IN: 0xFFF67016(Code_Near_Call)
  FFF65DE6  6E68              pushm   r6-r8
  FFF65DE8  60C0              sub     #0Ch, sp
  FFF65DEA  EF28              mov.l   r2, r8
  FFF65DEC  EF17              mov.l   r1, r7
  FFF65DEE  FB223DF2F9FF      mov.l   #unk_FFF9F23D, r2  ; XREF OUT: 0xFFF9F23D:unk_FFF9F23D
  FFF65DF4  EF01              mov.l   sp, r1
  FFF65DF6  66C3              mov.l   #0Ch, r3
  FFF65DF8  7F8F              smovf
  FFF65DFA  FB426479F8FF      mov.l   #byte_FFF87964, r4; BE32 data -> 0xFFF9F264  ; XREF OUT: 0xFFF87964:byte_FFF87964
  FFF65E00  E44001            mov.l   [r4], 0Ch+var_8[sp]
  FFF65E03  EF71              mov.l   r7, r1
  FFF65E05  7543BB            mov.l   #-45h, r3
  FFF65E08  6602              mov.l   #0, r2
  FFF65E0A  7F88              sstr.b
  FFF65E0C  EF71              mov.l   r7, r1
  FFF65E0E  598501            movu.b  1[r8], r5
  FFF65E11  FB36FF            mov.l   #-1, r3
  FFF65E14  FE6502            mov.l   [r5, sp], r2
  FFF65E17  7F87              smovu
  FFF65E19  598501            movu.b  1[r8], r5
  FFF65E1C  6105              cmp     #0, r5
  FFF65E1E  17                beq.s   loc_FFF65E25  ; XREF OUT: 0xFFF65E25:loc_FFF65E25
  FFF65E1F  6125              cmp     #2, r5
  FFF65E21  2020              beq.b   loc_FFF65E41  ; XREF OUT: 0xFFF65E41:loc_FFF65E41
  FFF65E23  2E37              bra.b   loc_FFF65E5A  ; XREF OUT: 0xFFF65E5A:loc_FFF65E5A
loc_FFF65E25:
  ; XREF IN: 0xFFF65E1E(Code_Near_Jump)
  FFF65E25  718603            add     #3, r8, r6
  FFF65E28  EF63              mov.l   r6, r3
  FFF65E2A  EF71              mov.l   r7, r1
  FFF65E2C  6602              mov.l   #0, r2
  FFF65E2E  391CFD            bsr.w   sub_FFF65B4A  ; XREF OUT: 0xFFF65B4A:sub_FFF65B4A
  FFF65E31  EF64              mov.l   r6, r4
  FFF65E33  71830C            add     #0Ch, r8, r3
  FFF65E36  6602              mov.l   #0, r2
  FFF65E38  717132            add     #32h, r7, r1 ; '2'
  FFF65E3B  053CC4FF          bsr.a   sub_FFF62277  ; XREF OUT: 0xFFF62277:sub_FFF62277
  FFF65E3F  2E25              bra.b   loc_FFF65E64  ; XREF OUT: 0xFFF65E64:loc_FFF65E64
loc_FFF65E41:
  ; XREF IN: 0xFFF65E21(Code_Near_Jump)
  FFF65E41  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF65E47  5853              movu.b  [r5], r3
  FFF65E49  FB22F3CEF9FF      mov.l   #aCIc7100Voicetx, r2; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF65E4F  6C53              shll    #5, r3
  FFF65E51  EF71              mov.l   r7, r1
  FFF65E53  4B32              add     r3, r2
  FFF65E55  FB36FF            mov.l   #-1, r3
  FFF65E58  7F87              smovu
loc_FFF65E5A:
  ; XREF IN: 0xFFF65E23(Code_Near_Jump)
  FFF65E5A  718203            add     #3, r8, r2
  FFF65E5D  717132            add     #32h, r7, r1 ; '2'
  FFF65E60  0547C3FF          bsr.a   sub_FFF621A7  ; XREF OUT: 0xFFF621A7:sub_FFF621A7
loc_FFF65E64:
  ; XREF IN: 0xFFF65E3F(Code_Near_Jump)
  FFF65E64  F974B900          mov.b   #0, 0B9h[r7]
  FFF65E68  F974BA00          mov.b   #0, 0BAh[r7]
  FFF65E6C  3F6806            rtsd    #18h, r6-r8
