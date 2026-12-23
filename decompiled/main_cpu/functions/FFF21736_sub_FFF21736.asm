; ============================================================================
; Function: sub_FFF21736
; Address:  0xFFF21736 - 0xFFF21764 (size=46 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF21764 (sub_FFF21764) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF21795 (sub_FFF21795) [Code_Near_Jump]
; ============================================================================

sub_FFF21736:
  ; XREF IN: 0xFFF216A5(Data_Offset)
  FFF21736  05A05601          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF2173A  6101              cmp     #0, r1
  FFF2173C  2125              bne.b   loc_FFF21761  ; XREF OUT: 0xFFF21761:loc_FFF21761
  FFF2173E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21744  F457              btst    #7, [r5].b
  FFF21746  2110              bne.b   loc_FFF21756  ; XREF OUT: 0xFFF21756:loc_FFF21756
  FFF21748  F456              btst    #6, [r5].b
  FFF2174A  17                beq.s   loc_FFF21751  ; XREF OUT: 0xFFF21751:loc_FFF21751
  FFF2174B  3913FF            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF2174E  6101              cmp     #0, r1
  FFF21750  16                beq.s   loc_FFF21756  ; XREF OUT: 0xFFF21756:loc_FFF21756
loc_FFF21751:
  ; XREF IN: 0xFFF2174A(Code_Near_Jump)
  FFF21751  6601              mov.l   #0, r1
  FFF21753  391100            bsr.w   sub_FFF21764  ; XREF OUT: 0xFFF21764:sub_FFF21764
loc_FFF21756:
  ; XREF IN: 0xFFF21746(Code_Near_Jump), 0xFFF21750(Code_Near_Jump)
  FFF21756  754246            mov.l   #46h, r2 ; 'F'
  FFF21759  6621              mov.l   #2, r1
  FFF2175B  05843700          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF2175F  2E36              bra.b   sub_FFF21795  ; XREF OUT: 0xFFF21795:sub_FFF21795
loc_FFF21761:
  ; XREF IN: 0xFFF2173C(Code_Near_Jump)
  FFF21761  6621              mov.l   #2, r1
  FFF21763  02                rts
