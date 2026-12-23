; ============================================================================
; Function: sub_FFF1F04E
; Address:  0xFFF1F04E - 0xFFF1F09B (size=77 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F04E:
  ; XREF IN: 0xFFF7F424(Data_Offset)
  FFF1F04E  FB5208AB0000      mov.l   #byte_AB08, r5  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F054  5854              movu.b  [r5], r4
  FFF1F056  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1F05C  F55707            btst    #7, 7[r5].b
  FFF1F05F  2018              beq.b   loc_FFF1F077  ; XREF OUT: 0xFFF1F077:loc_FFF1F077
  FFF1F061  755430            cmp     #30h, r4 ; '0'
  FFF1F064  2134              bne.b   loc_FFF1F098  ; XREF OUT: 0xFFF1F098:loc_FFF1F098
  FFF1F066  6602              mov.l   #0, r2
  FFF1F068  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F06E  6614              mov.l   #1, r4
  FFF1F070  EF23              mov.l   r2, r3
  FFF1F072  39DEFB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F075  2E23              bra.b   loc_FFF1F098  ; XREF OUT: 0xFFF1F098:loc_FFF1F098
loc_FFF1F077:
  ; XREF IN: 0xFFF1F05F(Code_Near_Jump)
  FFF1F077  FB129BF0F1FF      mov.l   #sub_FFF1F09B, r1  ; XREF OUT: 0xFFF1F09B:sub_FFF1F09B
  FFF1F07D  FB22CDF0F1FF      mov.l   #sub_FFF1F0CD, r2  ; XREF OUT: 0xFFF1F0CD:sub_FFF1F0CD
  FFF1F083  755430            cmp     #30h, r4 ; '0'
  FFF1F086  17                beq.s   loc_FFF1F08D  ; XREF OUT: 0xFFF1F08D:loc_FFF1F08D
  FFF1F087  6604              mov.l   #0, r4
  FFF1F089  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1F08C  0E                bra.s   loc_FFF1F092  ; XREF OUT: 0xFFF1F092:loc_FFF1F092
loc_FFF1F08D:
  ; XREF IN: 0xFFF1F086(Code_Near_Jump)
  FFF1F08D  6604              mov.l   #0, r4
  FFF1F08F  7543C8            mov.l   #-38h, r3
loc_FFF1F092:
  ; XREF IN: 0xFFF1F08C(Code_Near_Jump)
  FFF1F092  39BEFB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F095  6611              mov.l   #1, r1
  FFF1F097  02                rts
loc_FFF1F098:
  ; XREF IN: 0xFFF1F064(Code_Near_Jump), 0xFFF1F075(Code_Near_Jump)
  FFF1F098  6621              mov.l   #2, r1
  FFF1F09A  02                rts
