; ============================================================================
; Function: sub_FFF6AD1F
; Address:  0xFFF6AD1F - 0xFFF6AD60 (size=65 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF6B337 (sub_FFF6B337) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6AD1F:
  ; XREF IN: 0xFFF7FB1C(Data_Offset)
  FFF6AD1F  6641              mov.l   #4, r1
  FFF6AD21  394406            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AD24  399C06            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AD27  6101              cmp     #0, r1
  FFF6AD29  14                beq.s   loc_FFF6AD2D  ; XREF OUT: 0xFFF6AD2D:loc_FFF6AD2D
  FFF6AD2A  38C906            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6AD2D:
  ; XREF IN: 0xFFF6AD29(Code_Near_Jump)
  FFF6AD2D  390A06            bsr.w   sub_FFF6B337  ; XREF OUT: 0xFFF6B337:sub_FFF6B337
  FFF6AD30  6101              cmp     #0, r1
  FFF6AD32  200D              beq.b   loc_FFF6AD3F  ; XREF OUT: 0xFFF6AD3F:loc_FFF6AD3F
  FFF6AD34  6603              mov.l   #0, r3
  FFF6AD36  6612              mov.l   #1, r2
  FFF6AD38  75415A            mov.l   #5Ah, r1 ; 'Z'
  FFF6AD3B  047362FA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6AD3F:
  ; XREF IN: 0xFFF6AD32(Code_Near_Jump)
  FFF6AD3F  05F0D9FF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AD43  6101              cmp     #0, r1
  FFF6AD45  11                beq.s   loc_FFF6AD4E  ; XREF OUT: 0xFFF6AD4E:loc_FFF6AD4E
  FFF6AD46  059898FD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AD4A  6101              cmp     #0, r1
  FFF6AD4C  2113              bne.b   loc_FFF6AD5F  ; XREF OUT: 0xFFF6AD5F:loc_FFF6AD5F
loc_FFF6AD4E:
  ; XREF IN: 0xFFF6AD45(Code_Near_Jump)
  FFF6AD4E  6603              mov.l   #0, r3
  FFF6AD50  FB224BA9F6FF      mov.l   #sub_FFF6A94B, r2  ; XREF OUT: 0xFFF6A94B:sub_FFF6A94B
  FFF6AD56  EF34              mov.l   r3, r4
  FFF6AD58  75412C            mov.l   #2Ch, r1 ; ','
  FFF6AD5B  041262FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF6AD5F:
  ; XREF IN: 0xFFF6AD4C(Code_Near_Jump)
  FFF6AD5F  02                rts
