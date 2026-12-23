; ============================================================================
; Function: sub_FFF1244D
; Address:  0xFFF1244D - 0xFFF125CA (size=381 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0652D (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF1B818 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13422 (sub_FFF13422) [Code_Near_Call]
; ============================================================================

sub_FFF1244D:
  ; XREF IN: 0xFFF0652D(Code_Near_Call), 0xFFF1B818(Code_Near_Call)
  FFF1244D  FB42868D0000      mov.l   #byte_8D86, r4  ; XREF OUT: 0x00008D86:byte_8D86
  FFF12453  F84400            mov.b   #0, [r4]
  FFF12456  FB42C22C0000      mov.l   #byte_2CC2, r4  ; XREF OUT: 0x00002CC2:byte_2CC2
  FFF1245C  F849FFFF          mov.w   #-1, [r4]
  FFF12460  6605              mov.l   #0, r5
  FFF12462  FB427D8D0000      mov.l   #byte_8D7D, r4  ; XREF OUT: 0x00008D7D:byte_8D7D
  FFF12468  C345              mov.b   r5, [r4]
  FFF1246A  FB427E8D0000      mov.l   #byte_8D7E, r4  ; XREF OUT: 0x00008D7E:byte_8D7E
  FFF12470  C345              mov.b   r5, [r4]
  FFF12472  FB427F8D0000      mov.l   #byte_8D7F, r4  ; XREF OUT: 0x00008D7F:byte_8D7F
  FFF12478  C345              mov.b   r5, [r4]
  FFF1247A  FB42808D0000      mov.l   #byte_8D80, r4  ; XREF OUT: 0x00008D80:byte_8D80
  FFF12480  C345              mov.b   r5, [r4]
  FFF12482  FB42818D0000      mov.l   #byte_8D81, r4  ; XREF OUT: 0x00008D81:byte_8D81
  FFF12488  C345              mov.b   r5, [r4]
  FFF1248A  FB42828D0000      mov.l   #byte_8D82, r4  ; XREF OUT: 0x00008D82:byte_8D82
  FFF12490  C345              mov.b   r5, [r4]
  FFF12492  FB42838D0000      mov.l   #byte_8D83, r4  ; XREF OUT: 0x00008D83:byte_8D83
  FFF12498  C345              mov.b   r5, [r4]
  FFF1249A  FB42848D0000      mov.l   #byte_8D84, r4  ; XREF OUT: 0x00008D84:byte_8D84
  FFF124A0  C345              mov.b   r5, [r4]
  FFF124A2  FB42858D0000      mov.l   #byte_8D85, r4  ; XREF OUT: 0x00008D85:byte_8D85
  FFF124A8  C345              mov.b   r5, [r4]
  FFF124AA  FB42878D0000      mov.l   #byte_8D87, r4  ; XREF OUT: 0x00008D87:byte_8D87
  FFF124B0  C345              mov.b   r5, [r4]
  FFF124B2  FB42888D0000      mov.l   #byte_8D88, r4  ; XREF OUT: 0x00008D88:byte_8D88
  FFF124B8  C345              mov.b   r5, [r4]
  FFF124BA  FB42898D0000      mov.l   #byte_8D89, r4  ; XREF OUT: 0x00008D89:byte_8D89
  FFF124C0  C345              mov.b   r5, [r4]
  FFF124C2  FB428E8D0000      mov.l   #byte_8D8E, r4  ; XREF OUT: 0x00008D8E:byte_8D8E
  FFF124C8  F84402            mov.b   #2, [r4]
  FFF124CB  FB12D0040000      mov.l   #byte_4D0, r1  ; XREF OUT: 0x000004D0:byte_4D0
  FFF124D1  75435C            mov.l   #5Ch, r3 ; '\'
  FFF124D4  7542FF            mov.l   #-1, r2
  FFF124D7  7F88              sstr.b
  FFF124D9  FB4274040000      mov.l   #byte_474, r4  ; XREF OUT: 0x00000474:byte_474
  FFF124DF  F84A0601          mov.l   #106h, [r4]
  FFF124E3  F9420100000001    mov.l   #1000000h, 4[r4]
  FFF124EA  F942026C980220    mov.l   #2002986Ch, 8[r4]
  FFF124F1  F9420303000022    mov.l   #22000003h, 0Ch[r4]
  FFF124F8  F9420408FF0023    mov.l   #2300FF08h, 10h[r4]
  FFF124FF  F9420500000024    mov.l   #24000000h, 14h[r4]
  FFF12506  F9420600000025    mov.l   #25000000h, 18h[r4]
  FFF1250D  F9420780800027    mov.l   #27008080h, 1Ch[r4]
  FFF12514  F9420855550040    mov.l   #40005555h, 20h[r4]
  FFF1251B  F9420900000041    mov.l   #41000000h, 24h[r4]
  FFF12522  F9420A00000042    mov.l   #42000000h, 28h[r4]
  FFF12529  F9420B00000043    mov.l   #43000000h, 2Ch[r4]
  FFF12530  F9420C00000048    mov.l   #48000000h, 30h[r4]
  FFF12537  F9420D0006FF49    mov.l   #49FF0600h, 34h[r4]
  FFF1253E  F9420E0000004A    mov.l   #4A000000h, 38h[r4]
  FFF12545  F9420F0000004B    mov.l   #4B000000h, 3Ch[r4]
  FFF1254C  F942100000004C    mov.l   #4C000000h, 40h[r4]
  FFF12553  F942110000004D    mov.l   #4D000000h, 44h[r4]
  FFF1255A  F942120000004E    mov.l   #4E000000h, 48h[r4]
  FFF12561  F942130000004F    mov.l   #4F000000h, 4Ch[r4]
  FFF12568  F9421400000061    mov.l   #61000000h, 50h[r4]
  FFF1256F  F9421500000062    mov.l   #62000000h, 54h[r4]
  FFF12576  F942160000006B    mov.l   #6B000000h, 58h[r4]
  FFF1257D  FB428F8D0000      mov.l   #byte_8D8F, r4  ; XREF OUT: 0x00008D8F:byte_8D8F
  FFF12583  F84400            mov.b   #0, [r4]
  FFF12586  399C0E            bsr.w   sub_FFF13422  ; XREF OUT: 0xFFF13422:sub_FFF13422
  FFF12589  FB428F8D0000      mov.l   #byte_8D8F, r4  ; XREF OUT: 0x00008D8F:byte_8D8F
  FFF1258F  F84401            mov.b   #1, [r4]
  FFF12592  FB122C040000      mov.l   #byte_42C, r1  ; XREF OUT: 0x0000042C:byte_42C
  FFF12598  754340            mov.l   #40h, r3 ; '@'
  FFF1259B  6602              mov.l   #0, r2
  FFF1259D  7F88              sstr.b
  FFF1259F  6605              mov.l   #0, r5
  FFF125A1  FB42918D0000      mov.l   #byte_8D91, r4  ; XREF OUT: 0x00008D91:byte_8D91
  FFF125A7  C345              mov.b   r5, [r4]
  FFF125A9  FB42C62C0000      mov.l   #byte_2CC6, r4  ; XREF OUT: 0x00002CC6:byte_2CC6
  FFF125AF  D345              mov.w   r5, [r4]
  FFF125B1  FB42908D0000      mov.l   #byte_8D90, r4  ; XREF OUT: 0x00008D90:byte_8D90
  FFF125B7  C345              mov.b   r5, [r4]
  FFF125B9  FB42C42C0000      mov.l   #byte_2CC4, r4  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF125BF  D345              mov.w   r5, [r4]
  FFF125C1  FB42928D0000      mov.l   #byte_8D92, r4  ; XREF OUT: 0x00008D92:byte_8D92
  FFF125C7  C345              mov.b   r5, [r4]
  FFF125C9  02                rts
