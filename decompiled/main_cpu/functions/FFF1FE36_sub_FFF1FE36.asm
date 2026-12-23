; ============================================================================
; Function: sub_FFF1FE36
; Address:  0xFFF1FE36 - 0xFFF1FE8E (size=88 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6BEAA (sub_FFF6BEAA) [Code_Near_Call]
;   -> 0xFFF65FF8 (sub_FFF65FF8) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF1FE36:
  ; XREF IN: 0xFFF1FDFF(Data_Offset)
  FFF1FE36  0574C004          bsr.a   sub_FFF6BEAA  ; XREF OUT: 0xFFF6BEAA:sub_FFF6BEAA
  FFF1FE3A  6101              cmp     #0, r1
  FFF1FE3C  2147              bne.b   loc_FFF1FE83  ; XREF OUT: 0xFFF1FE83:loc_FFF1FE83
  FFF1FE3E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1FE44  B94D              movu.w  0Ah[r4], r5
  FFF1FE46  755538            cmp     #38h, r5 ; '8'
  FFF1FE49  2010              beq.b   loc_FFF1FE59  ; XREF OUT: 0xFFF1FE59:loc_FFF1FE59
  FFF1FE4B  FB426479F8FF      mov.l   #byte_FFF87964, r4; BE32 data -> 0xFFF9F264  ; XREF OUT: 0xFFF87964:byte_FFF87964
  FFF1FE51  EC41              mov.l   [r4], r1
  FFF1FE53  FB5A1027          mov.l   #2710h, r5
  FFF1FE57  2E19              bra.b   loc_FFF1FE70  ; XREF OUT: 0xFFF1FE70:loc_FFF1FE70
loc_FFF1FE59:
  ; XREF IN: 0xFFF1FE49(Code_Near_Jump)
  FFF1FE59  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF1FE5F  5854              movu.b  [r5], r4
  FFF1FE61  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF1FE67  6C54              shll    #5, r4
  FFF1FE69  4B41              add     r4, r1
  FFF1FE6B  FB5E905F01        mov.l   #byte_15F90, r5  ; XREF OUT: 0x00015F90:byte_15F90
loc_FFF1FE70:
  ; XREF IN: 0xFFF1FE57(Code_Near_Jump)
  FFF1FE70  7EA5              push.l  r5
  FFF1FE72  6040              sub     #4, sp
  FFF1FE74  6603              mov.l   #0, r3
  FFF1FE76  F80400            mov.b   #0, 8+var_8[sp]
  FFF1FE79  6614              mov.l   #1, r4
  FFF1FE7B  EF32              mov.l   r3, r2
  FFF1FE7D  057B6104          bsr.a   sub_FFF65FF8  ; XREF OUT: 0xFFF65FF8:sub_FFF65FF8
  FFF1FE81  6280              add     #8, sp
loc_FFF1FE83:
  ; XREF IN: 0xFFF1FE3C(Code_Near_Jump)
  FFF1FE83  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FE89  F054              bset    #4, [r5].b
  FFF1FE8B  6601              mov.l   #0, r1
  FFF1FE8D  02                rts
