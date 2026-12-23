; ============================================================================
; Function: App_Vec_071
; Address:  0x0000437E - 0x00004418 (size=154 bytes, chunks=1)
; Callers (1):
;   <- 0x0000411C (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_071:
  ; XREF IN: 0x0000411C(Code_Near_Jump), 0x0000411C(Data_Offset)
  0000437E  6B00FF82          mov.w   @0xFFFFFF82:16, r0  ; XREF OUT: 0xFFFFFF82
  00004382  79100999          add.w   #0x999, r0
  00004386  6B80FF82          mov.w   r0, @0xFFFFFF82:16  ; XREF OUT: 0xFFFFFF82
  0000438A  7F8D7200          bclr    #0, @0xFFFFFF8D:8  ; XREF OUT: 0xFFFFFF8D
  0000438E  6A08E258          mov.b   @0xFFFFE258:16, r0l  ; XREF OUT: 0xFFFFE258
  00004392  0A08              inc.b   r0l
  00004394  6A88E258          mov.b   r0l, @0xFFFFE258:16  ; XREF OUT: 0xFFFFE258
  00004398  6A08E268          mov.b   @0xFFFFE268:16, r0l  ; XREF OUT: 0xFFFFE268
  0000439C  0A08              inc.b   r0l
  0000439E  0C89              mov.b   r0l, r1l
  000043A0  6A88E268          mov.b   r0l, @0xFFFFE268:16  ; XREF OUT: 0xFFFFE268
  000043A4  7308              btst    #0, r0l
  000043A6  5860006C          bne     locret_4416:16  ; XREF OUT: 0x00004416:locret_4416
  000043AA  6A08E25A          mov.b   @0xFFFFE25A:16, r0l  ; XREF OUT: 0xFFFFE25A
  000043AE  0A08              inc.b   r0l
  000043B0  6A88E25A          mov.b   r0l, @0xFFFFE25A:16  ; XREF OUT: 0xFFFFE25A
  000043B4  6B00E25C          mov.w   @0xFFFFE25C:16, r0  ; XREF OUT: 0xFFFFE25C
  000043B8  0B50              inc.w   #1, r0
  000043BA  6B80E25C          mov.w   r0, @0xFFFFE25C:16  ; XREF OUT: 0xFFFFE25C
  000043BE  7319              btst    #1, r1l
  000043C0  4654              bne     locret_4416:8  ; XREF OUT: 0x00004416:locret_4416
  000043C2  6A08E25E          mov.b   @0xFFFFE25E:16, r0l  ; XREF OUT: 0xFFFFE25E
  000043C6  0A08              inc.b   r0l
  000043C8  6A88E25E          mov.b   r0l, @0xFFFFE25E:16  ; XREF OUT: 0xFFFFE25E
  000043CC  6A08E269          mov.b   @0xFFFFE269:16, r0l  ; XREF OUT: 0xFFFFE269
  000043D0  0A08              inc.b   r0l
  000043D2  6A88E269          mov.b   r0l, @0xFFFFE269:16  ; XREF OUT: 0xFFFFE269
  000043D6  A805              cmp.b   #5, r0l
  000043D8  4610              bne     loc_43EA:8  ; XREF OUT: 0x000043EA:loc_43EA
  000043DA  1888              sub.b   r0l, r0l
  000043DC  6A88E269          mov.b   r0l, @0xFFFFE269:16  ; XREF OUT: 0xFFFFE269
  000043E0  6A08E262          mov.b   @0xFFFFE262:16, r0l  ; XREF OUT: 0xFFFFE262
  000043E4  0A08              inc.b   r0l
  000043E6  6A88E262          mov.b   r0l, @0xFFFFE262:16  ; XREF OUT: 0xFFFFE262
loc_43EA:
  ; XREF IN: 0x000043D8(Code_Near_Jump)
  000043EA  7329              btst    #2, r1l
  000043EC  4628              bne     locret_4416:8  ; XREF OUT: 0x00004416:locret_4416
  000043EE  6A08E260          mov.b   @0xFFFFE260:16, r0l  ; XREF OUT: 0xFFFFE260
  000043F2  0A08              inc.b   r0l
  000043F4  6A88E260          mov.b   r0l, @0xFFFFE260:16  ; XREF OUT: 0xFFFFE260
  000043F8  A9C8              cmp.b   #0xC8, r1l
  000043FA  461A              bne     locret_4416:8  ; XREF OUT: 0x00004416:locret_4416
  000043FC  1888              sub.b   r0l, r0l
  000043FE  6A88E268          mov.b   r0l, @0xFFFFE268:16  ; XREF OUT: 0xFFFFE268
  00004402  6A08E264          mov.b   @0xFFFFE264:16, r0l  ; XREF OUT: 0xFFFFE264
  00004406  0A08              inc.b   r0l
  00004408  6A88E264          mov.b   r0l, @0xFFFFE264:16  ; XREF OUT: 0xFFFFE264
  0000440C  6B00E266          mov.w   @0xFFFFE266:16, r0  ; XREF OUT: 0xFFFFE266
  00004410  0B50              inc.w   #1, r0
  00004412  6B80E266          mov.w   r0, @0xFFFFE266:16  ; XREF OUT: 0xFFFFE266
locret_4416:
  ; XREF IN: 0x000043A6(Code_Near_Jump), 0x000043C0(Code_Near_Jump), 0x000043EC(Code_Near_Jump), 0x000043FA(Code_Near_Jump)
  00004416  5470              rts
